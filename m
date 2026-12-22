From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imposm: 0.14.2 -> 0.15.0
Date: Tue, 22 Dec 2026 16:50:48 +0000
Message-ID: <606030.patch.c08f28e28295@nixpkgs.nixlore.dev>
In-Reply-To: <606030@nixpkgs.nixlore.dev>
References: <606030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606030/commits/c08f28e282957290c08827d51a219ccd7a5776f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222165048.-fBdLw7bCpx-kvzFFdWdd1Scr7oMqJolTx50xOb6eXc@z>

---
 pkgs/by-name/im/imposm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imposm/package.nix b/pkgs/by-name/im/imposm/package.nix
index aa79d245d2cf..306649400263 100644
--- a/pkgs/by-name/im/imposm/package.nix
+++ b/pkgs/by-name/im/imposm/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "imposm";
-  version = "0.14.2";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "omniscale";
     repo = "imposm3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bl6LSF/aN/c0lH93fxm2HGvxs7Grv4qJc/iN04AlQP0=";
+    hash = "sha256-xlVAo8z1vANxNNkQDiOVUaeG4JbGvPehv/jGtehjz2Q=";
   };
 
   vendorHash = null;
