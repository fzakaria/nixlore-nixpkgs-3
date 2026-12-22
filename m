From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jwtinfo: 0.8.0 -> 0.9.0
Date: Tue, 22 Dec 2026 08:55:36 +0000
Message-ID: <605924.patch.744ce9537d45@nixpkgs.nixlore.dev>
In-Reply-To: <605924@nixpkgs.nixlore.dev>
References: <605924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605924/commits/744ce9537d457cf865c6994ff1caff0d1bcd0ed8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwtinfo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jw/jwtinfo/package.nix b/pkgs/by-name/jw/jwtinfo/package.nix
index a8f4d9310795..5f7c04629767 100644
--- a/pkgs/by-name/jw/jwtinfo/package.nix
+++ b/pkgs/by-name/jw/jwtinfo/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jwtinfo";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "lmammino";
     repo = "jwtinfo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uWDc/VlCpPYbLQSMKFg4yySlyvAH6hrXrBt07Hk6LxA=";
+    hash = "sha256-BZkemRBdC0c0aqjb5yRpBC1YY7KcnNynY+0Z1abTIF4=";
   };
 
-  cargoHash = "sha256-+TgVynvAVSACV/SjLEW+4VnbFvC5xzluKUCYG4PdC1k=";
+  cargoHash = "sha256-6aZHhJFzdQsDQizA5x/JPez8uVqAHkM+Va0L7wXzqzk=";
 
   meta = {
     description = "Command-line tool to get information about JWTs";
