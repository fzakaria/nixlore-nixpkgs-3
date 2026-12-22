From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcsuper: 2.1.4 -> 2.1.5
Date: Tue, 22 Dec 2026 04:48:07 +0000
Message-ID: <605853.patch.d3e1021d6e51@nixpkgs.nixlore.dev>
In-Reply-To: <605853@nixpkgs.nixlore.dev>
References: <605853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605853/commits/d3e1021d6e51dcdffd1c1a3092f8b4aaa28bb4bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qc/qcsuper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qc/qcsuper/package.nix b/pkgs/by-name/qc/qcsuper/package.nix
index 49595c217bca..de07d2ea7ffb 100644
--- a/pkgs/by-name/qc/qcsuper/package.nix
+++ b/pkgs/by-name/qc/qcsuper/package.nix
@@ -15,14 +15,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "qcsuper";
-  version = "2.1.4";
+  version = "2.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "P1sec";
     repo = "QCSuper";
     tag = finalAttrs.version;
-    hash = "sha256-e2Mb3hGTIl8TYPBEB0qlrb0Q9LA21hlIpgMIzfHuzvI=";
+    hash = "sha256-qDY+jni0nM+BCaQ/tqifRF1s0HAuKp8bcOXyAKZiALo=";
   };
 
   build-system = [ poetry-core ];
