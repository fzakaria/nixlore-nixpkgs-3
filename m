From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsautocomplete: 0.88.2 -> 0.88.3
Date: Mon, 28 Dec 2026 23:38:44 +0000
Message-ID: <608727.patch.be9ac742b282@nixpkgs.nixlore.dev>
In-Reply-To: <608727@nixpkgs.nixlore.dev>
References: <608727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608727/commits/be9ac742b282891f2f67714a29a2a3577cfe0eaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsautocomplete/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fs/fsautocomplete/package.nix b/pkgs/by-name/fs/fsautocomplete/package.nix
index ce839686d9fb..853d0f64fc3d 100644
--- a/pkgs/by-name/fs/fsautocomplete/package.nix
+++ b/pkgs/by-name/fs/fsautocomplete/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "fsautocomplete";
-  version = "0.88.2";
+  version = "0.88.3";
 
   src = fetchFromGitHub {
     owner = "ionide";
     repo = "FsAutoComplete";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2c1TtZaM4aXzn7U/vJrTm1Weyxf+QIOWA+BhEmiXmsc=";
+    hash = "sha256-HqbkDSQ3OXgWG/1/WJesqzIizKxA02oEF9CpeQxJjMM=";
   };
 
   nugetDeps = ./deps.json;
