From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thrift-ls: 0.2.12 -> 0.2.13
Date: Mon, 14 Dec 2026 13:10:12 +0000
Message-ID: <602315.patch.690e58bd06e6@nixpkgs.nixlore.dev>
In-Reply-To: <602315@nixpkgs.nixlore.dev>
References: <602315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602315/commits/690e58bd06e67839098dd3df5b5990ea5e08ff86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thrift-ls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thrift-ls/package.nix b/pkgs/by-name/th/thrift-ls/package.nix
index 57e9270b02eb..567ba249d79e 100644
--- a/pkgs/by-name/th/thrift-ls/package.nix
+++ b/pkgs/by-name/th/thrift-ls/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "thrift-ls";
-  version = "0.2.12";
+  version = "0.2.13";
 
   src = fetchFromGitHub {
     owner = "joyme123";
     repo = "thrift-ls";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Ts0zy/wBjZTm71Umk46KBkdbUm/Akf/KXdoKp8G95ks=";
+    hash = "sha256-qNmbbQIjpFI/ilO7caisu9W9fx305lzcWn32WVnT9vA=";
   };
 
-  vendorHash = "sha256-SGCJ12BxjFUQ7bnaNY0bvrrtm2qNNrwYKKfNEi1lPco=";
+  vendorHash = "sha256-0P9u5pnsRUngH5edC9WwRpI7L/LcqJbX6F/048LNWZw=";
 
   postInstall = ''
     mv $out/bin/thrift-ls $out/bin/thriftls
