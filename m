From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windsend-rs: 1.7.5 -> 1.8.1
Date: Tue, 29 Dec 2026 23:01:57 +0000
Message-ID: <609193.patch.db1150d365fb@nixpkgs.nixlore.dev>
In-Reply-To: <609193@nixpkgs.nixlore.dev>
References: <609193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609193/commits/db1150d365fbddd3e092d4122cf943f7dbc923eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windsend-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/windsend-rs/package.nix b/pkgs/by-name/wi/windsend-rs/package.nix
index 73a032d5f59d..dd57b069ae22 100644
--- a/pkgs/by-name/wi/windsend-rs/package.nix
+++ b/pkgs/by-name/wi/windsend-rs/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "windsend-rs";
-  version = "1.7.5";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "doraemonkeys";
     repo = "WindSend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-we/msDVdxf9V8H14R4Sa5HX0/dALutLN8TIRhbDRLsw=";
+    hash = "sha256-e0R/EIfXVTw0PnWaSOoEKuQVFiHGPmBKz+uPmWKAsnE=";
   };
 
-  cargoHash = "sha256-q/BDHdS58j2Wa+Kq4XI1+Kh4oORog7CA57bMsV33Nws=";
+  cargoHash = "sha256-ARNfe9UsXvZKaIo2UcFS30oAAtPzNN3vkE1v4m7dXkE=";
 
   sourceRoot = "${finalAttrs.src.name}/windSend-rs";
 
