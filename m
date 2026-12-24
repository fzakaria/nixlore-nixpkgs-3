From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code2prompt: 4.2.0 -> 4.3.0
Date: Thu, 24 Dec 2026 12:32:08 +0000
Message-ID: <606890.patch.d38e35277cbc@nixpkgs.nixlore.dev>
In-Reply-To: <606890@nixpkgs.nixlore.dev>
References: <606890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606890/commits/d38e35277cbc721dbc8c9d385c355a09b99f4fa4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code2prompt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/code2prompt/package.nix b/pkgs/by-name/co/code2prompt/package.nix
index 6a40a9890d18..c2f2221b21b8 100644
--- a/pkgs/by-name/co/code2prompt/package.nix
+++ b/pkgs/by-name/co/code2prompt/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "code2prompt";
-  version = "4.2.0";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "mufeedvh";
     repo = "code2prompt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gh8SsSTZW7QlyyC3SWJ5pOK2x85/GT7+LPJn2Jeczpc=";
+    hash = "sha256-Fko8ixlDOCoz9akkGGBTUoBOvVWVznrOrWSIfTME8uY=";
   };
 
-  cargoHash = "sha256-t4HpGqojIkw9OBUAYz4ZEaB7XyHQxkFB2HtlkGKbe2s=";
+  cargoHash = "sha256-hT+AptIkymJZv4ApVX0i/oY85nmF5NW047GfdIVFG34=";
 
   nativeBuildInputs = [
     pkg-config
