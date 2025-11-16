// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {EvidenceContract} from "../src/EvidenceContract.sol";

contract EvidenceContractTest is Test {
    EvidenceContract public evidenceContract;

    function setUp() public {
        evidenceContract = new EvidenceContract();
    }

    function test_UploadAndRetrieveEvidence() public {
        // Datos de prueba
        string memory caseId = "Caso-001";
        string memory fileCid = "QmYwAPJzv5CZsnA625s3Xf2nemtYgPpHdWEz79ojWnPbdG";
        string memory fileName = "evidencia_video.mp4";
        string memory fileType = "video/mp4";

        // Subir evidencia
        evidenceContract.uploadEvidence(caseId, fileCid, fileName, fileType);

        // Recuperar evidencia
        EvidenceContract.EvidenceFile memory evidence = evidenceContract.getEvidence(1);

        // Verificaciones
        assertEq(evidence.id, 1);
        assertEq(evidence.caseIdentifier, caseId);
        assertEq(evidence.fileCid, fileCid);
        assertEq(evidence.fileName, fileName);
        assertEq(evidence.fileType, fileType);
        assertEq(evidence.uploader, address(this));
        assertGt(evidence.timestamp, 0);
        
        // Verificar contador
        assertEq(evidenceContract.getEvidenceCount(), 1);
    }

    function test_OnlyOwnerCanUpload() public {
        // Crear una dirección diferente
        address notOwner = address(0x123);
        
        vm.prank(notOwner);
        vm.expectRevert("Only owner can call this function");
        evidenceContract.uploadEvidence("Caso-002", "QmTest", "test.mp4", "video/mp4");
    }

    function test_MultipleEvidenceUploads() public {
        // Subir primera evidencia
        evidenceContract.uploadEvidence("Caso-001", "QmCID1", "video1.mp4", "video/mp4");
        
        // Subir segunda evidencia
        evidenceContract.uploadEvidence("Caso-002", "QmCID2", "video2.mp4", "video/mp4");

        // Verificar contador
        assertEq(evidenceContract.getEvidenceCount(), 2);

        // Verificar primera evidencia
        EvidenceContract.EvidenceFile memory evidence1 = evidenceContract.getEvidence(1);
        assertEq(evidence1.caseIdentifier, "Caso-001");

        // Verificar segunda evidencia
        EvidenceContract.EvidenceFile memory evidence2 = evidenceContract.getEvidence(2);
        assertEq(evidence2.caseIdentifier, "Caso-002");
    }
}
