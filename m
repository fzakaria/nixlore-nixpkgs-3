From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] luaPackages.ldbus: Lua 5.1-5.4 -> Lua 5.1-5.5
Date: Mon, 14 Dec 2026 17:03:21 +0000
Message-ID: <602399.patch.9067b182bbe0@nixpkgs.nixlore.dev>
In-Reply-To: <602399@nixpkgs.nixlore.dev>
References: <602399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602399/commits/9067b182bbe08ffb7a05a845a98afc19bd85c81b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 054909f64031..b342ce8e81c1 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1455,7 +1455,7 @@ final: prev: {
       knownRockspec =
         (fetchurl {
           url = "mirror://luarocks/ldbus-scm-0.rockspec";
-          sha256 = "1c0h6fx7avzh89hl17v6simy1p4mjg8bimlsbjybks0zxznd8rbm";
+          sha256 = "1h2w58g9zznw6hs5cal5k5qwabcpzrb5ir3kaxxmmidb3kv65vsg";
         }).outPath;
       src = fetchFromGitHub {
         owner = "daurnimator";
@@ -1464,7 +1464,7 @@ final: prev: {
         hash = "sha256-K7sijzogLsPJUV6n5gmr1aFwEHTScwVWLVEZ6ejy6zo=";
       };
 
-      disabled = luaOlder "5.1" || luaAtLeast "5.5";
+      disabled = luaOlder "5.1" || luaAtLeast "5.6";
 
       meta = {
         homepage = "https://github.com/daurnimator/ldbus";
