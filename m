From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python313Packages.qiskit: update changelog
Date: Wed, 29 Apr 2026 23:57:46 +0000
Message-ID: <514904.patch.ba0f4efab9b6@nixpkgs.nixlore.dev>
In-Reply-To: <514904@nixpkgs.nixlore.dev>
References: <514904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514904/commits/ba0f4efab9b6546463a07ed9d092921297184b82
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qiskit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 0ba9dc47edce..9e781e7d2bf6 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -114,7 +114,7 @@ buildPythonPackage (finalAttrs: {
     '';
     homepage = "https://www.ibm.com/quantum/qiskit";
     downloadPage = "https://github.com/QISKit/qiskit/releases";
-    changelog = "https://docs.quantum.ibm.com/api/qiskit/release-notes";
+    changelog = "https://quantum.cloud.ibm.com/docs/en/api/qiskit/release-notes";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ chemonke ];
   };
