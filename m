From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.pure: 4.19.4 -> 4.19.5
Date: Wed, 16 Dec 2026 19:53:30 +0000
Message-ID: <603383.patch.f29cdc9a352f@nixpkgs.nixlore.dev>
In-Reply-To: <603383@nixpkgs.nixlore.dev>
References: <603383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603383/commits/f29cdc9a352f8ff07b1de3c4518f4aab76d57e08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/pure.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/pure.nix b/pkgs/shells/fish/plugins/pure.nix
index 11c48da29dd3..783fa28ad9b0 100644
--- a/pkgs/shells/fish/plugins/pure.nix
+++ b/pkgs/shells/fish/plugins/pure.nix
@@ -8,13 +8,13 @@
 }:
 buildFishPlugin (finalAttrs: {
   pname = "pure";
-  version = "4.19.4";
+  version = "4.19.5";
 
   src = fetchFromGitHub {
     owner = "pure-fish";
     repo = "pure";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gGRmQSSP8PkCtiov2x4qHDlPEVw3ksvO/za41DZY3+A=";
+    hash = "sha256-53rE4vh9cNXYUmDIWFrz5IbTV0J/Vx8B+re3F660Hlg=";
   };
 
   nativeCheckInputs = [ git ];
