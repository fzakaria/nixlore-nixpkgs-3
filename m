From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim-atlas: 0.16.4 -> 0.17.4
Date: Sun, 29 Nov 2026 00:35:29 +0000
Message-ID: <594814.patch.f61bbbb76a74@nixpkgs.nixlore.dev>
In-Reply-To: <594814@nixpkgs.nixlore.dev>
References: <594814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594814/commits/f61bbbb76a7445daa23f47dadede9ae556dabf19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim-atlas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nim-atlas/package.nix b/pkgs/by-name/ni/nim-atlas/package.nix
index b5e6de86e4e4..4420e7ec0786 100644
--- a/pkgs/by-name/ni/nim-atlas/package.nix
+++ b/pkgs/by-name/ni/nim-atlas/package.nix
@@ -21,12 +21,12 @@ in
 buildNimPackage (
   final: prev: rec {
     pname = "atlas";
-    version = "0.16.4";
+    version = "0.17.4";
     src = fetchFromGitHub {
       owner = "nim-lang";
       repo = "atlas";
       rev = "${version}";
-      hash = "sha256-zEj945h7Aw0dzzy1HBKVeAjHoO9HEW52jxem58N+7Cw=";
+      hash = "sha256-4OhqnaBDAz8lrxpP7gJ0QGKWl34foSNuPKx56tGPokg=";
     };
     buildInputs = [ openssl ];
     preConfigure = ''
