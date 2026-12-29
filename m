From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/35] python3Packages.uplc: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:20 +0000
Message-ID: <608806.patch.a892aaddacf5@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/a892aaddacf57839900ccbc06398e0d89a21737e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/python-modules/uplc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/uplc/default.nix b/pkgs/development/python-modules/uplc/default.nix
index 31a18e3c13fc..4d4be66ae8f9 100644
--- a/pkgs/development/python-modules/uplc/default.nix
+++ b/pkgs/development/python-modules/uplc/default.nix
@@ -55,6 +55,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/OpShin/uplc";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ aciceri ];
-    mainProgram = "opshin";
+    mainProgram = "uplc";
   };
 }
