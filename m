From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/35] certi: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:55:55 +0000
Message-ID: <608806.patch.15d95ce670a2@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/15d95ce670a27847c98e4a297e7933e8a200e9de
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/ce/certi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/certi/package.nix b/pkgs/by-name/ce/certi/package.nix
index 44abc8c97ba4..0bd996875123 100644
--- a/pkgs/by-name/ce/certi/package.nix
+++ b/pkgs/by-name/ce/certi/package.nix
@@ -35,6 +35,6 @@ python3.pkgs.buildPythonApplication {
     homepage = "https://github.com/zer1t0/certi";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "certi";
+    mainProgram = "certi.py";
   };
 }
