From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nanosaur2: fix license
Date: Sat, 02 Jan 2027 09:40:40 +0000
Message-ID: <610496.patch.16a71ea3526d@nixpkgs.nixlore.dev>
In-Reply-To: <610496@nixpkgs.nixlore.dev>
References: <610496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610496/commits/16a71ea3526dd443398c8c02cae99f99e725d453
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanosaur2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nanosaur2/package.nix b/pkgs/by-name/na/nanosaur2/package.nix
index 7e4b31dbf7d4..645f61d76a71 100644
--- a/pkgs/by-name/na/nanosaur2/package.nix
+++ b/pkgs/by-name/na/nanosaur2/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
       Is a continuation of the original Nanosaur storyline, only this time you get to fly a pterodactyl who’s loaded with hi-tech weaponry.
     '';
     homepage = "https://github.com/jorio/Nanosaur2";
-    license = lib.licenses.cc-by-sa-40;
+    license = lib.licenses.cc-by-nc-sa-40;
     mainProgram = "Nanosaur2";
     maintainers = with lib.maintainers; [
       iedame
