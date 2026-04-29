From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python313Packages.qiskit-optimization: update changelog
Date: Wed, 29 Apr 2026 23:57:50 +0000
Message-ID: <514904.patch.7ef04485d324@nixpkgs.nixlore.dev>
In-Reply-To: <514904@nixpkgs.nixlore.dev>
References: <514904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514904/commits/7ef04485d32405462824cb5b6cc175bb7c089270
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qiskit-optimization/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qiskit-optimization/default.nix b/pkgs/development/python-modules/qiskit-optimization/default.nix
index b658f22736d4..37d2bb20c8d7 100644
--- a/pkgs/development/python-modules/qiskit-optimization/default.nix
+++ b/pkgs/development/python-modules/qiskit-optimization/default.nix
@@ -55,7 +55,7 @@ buildPythonPackage (finalAttrs: {
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
     downloadPage = "https://github.com/qiskit-community/qiskit-optimization/releases";
-    changelog = "https://qiskit.org/documentation/release_notes.html";
+    changelog = "https://quantum.cloud.ibm.com/docs/en/api/qiskit/release-notes";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ chemonke ];
   };
