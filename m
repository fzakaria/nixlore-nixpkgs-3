From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellijPlugins.room: 1.2.1 -> 1.2.2
Date: Thu, 17 Dec 2026 03:09:48 +0000
Message-ID: <603493.patch.b605e02afdff@nixpkgs.nixlore.dev>
In-Reply-To: <603493@nixpkgs.nixlore.dev>
References: <603493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603493/commits/b605e02afdff952cdadecf884347e125a7f6763c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/rust/room.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/room.nix b/pkgs/by-name/ze/zellij/plugins/rust/room.nix
index 8705d1423e99..4bff361b451d 100644
--- a/pkgs/by-name/ze/zellij/plugins/rust/room.nix
+++ b/pkgs/by-name/ze/zellij/plugins/rust/room.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zellij-room";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "rvcas";
     repo = "room";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KHCt4U0uqK/qkTGq2/Jf5bqBBhVDqAgFh80RPpU/KY0=";
+    hash = "sha256-Ntz5k4jWGikwMb/oqgsOytJnzMmhOS03QbzNNBvN+VY=";
   };
 
-  cargoHash = "sha256-CtaMzE72YV/DPPhjxL6LCvA03J8MneSOnMdy4mkyXvE=";
+  cargoHash = "sha256-fJqoCCmNSDtmk3iHscRv9jPJuUQtpUshsmF8HrEFjHk=";
 
   meta = {
     description = "Quickly search and switch between tabs";
