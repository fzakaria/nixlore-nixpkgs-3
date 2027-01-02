From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nanosaur: fix license
Date: Sat, 02 Jan 2027 09:40:39 +0000
Message-ID: <610496.patch.e667d5f7de14@nixpkgs.nixlore.dev>
In-Reply-To: <610496@nixpkgs.nixlore.dev>
References: <610496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610496/commits/e667d5f7de14174663cec20b2e8239d5dc0f185d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanosaur/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nanosaur/package.nix b/pkgs/by-name/na/nanosaur/package.nix
index 4f25cc2cae39..115f5367f528 100644
--- a/pkgs/by-name/na/nanosaur/package.nix
+++ b/pkgs/by-name/na/nanosaur/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
       And you get to shoot at T-Rexes with nukes.
     '';
     homepage = "https://github.com/jorio/Nanosaur";
-    license = lib.licenses.cc-by-sa-40;
+    license = lib.licenses.cc-by-nc-sa-40;
     mainProgram = "Nanosaur";
     maintainers = with lib.maintainers; [
       iedame
