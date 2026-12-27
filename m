From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsharp: fix license
Date: Sun, 27 Dec 2026 23:58:11 +0000
Message-ID: <608278.patch.390e308547a7@nixpkgs.nixlore.dev>
In-Reply-To: <608278@nixpkgs.nixlore.dev>
References: <608278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608278/commits/390e308547a77e8ed61ccf7cdb42a4ccf08535ec
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

License was changed from ASL -> MIT in 2017 in 8c7d7905c [0].

[0]: https://github.com/dotnet/fsharp/commit/8c7d7905c
---
 pkgs/by-name/fs/fsharp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fs/fsharp/package.nix b/pkgs/by-name/fs/fsharp/package.nix
index ead61ec12c19..be8eec6184b9 100644
--- a/pkgs/by-name/fs/fsharp/package.nix
+++ b/pkgs/by-name/fs/fsharp/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Functional CLI language";
     homepage = "https://fsharp.org/";
-    license = lib.licenses.asl20;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       thoughtpolice
       raskin
