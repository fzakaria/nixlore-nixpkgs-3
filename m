From: "Ivar" <41924494+IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] Update pkgs/misc/drivers/xp-pen-g430/default.nix
Date: Sun, 22 Dec 2019 17:04:50 +0000
Message-ID: <76180.patch.6525975eb881@nixpkgs.nixlore.dev>
In-Reply-To: <76180@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180/commits/6525975eb8816f227e62871bb15899775b5de1a5
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/misc/drivers/xp-pen-g430/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/xp-pen-g430/default.nix b/pkgs/misc/drivers/xp-pen-g430/default.nix
index ab18f52dbf49..8db31eeba0fa 100644
--- a/pkgs/misc/drivers/xp-pen-g430/default.nix
+++ b/pkgs/misc/drivers/xp-pen-g430/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
   src = fetchzip {
     url = "https://download01.xp-pen.com/file/2019/08/Linux%20Beta%20Driver(${version}).zip";
     sha256 = "091kfqxxj90pdmwncgfl8ldi70pdhwryh3cls30654983m8cgnby";
-  } + ./Linux_Pentablet_V1.3.0.0.tar.gz;
+  } + /Linux_Pentablet_V1.3.0.0.tar.gz;
 
   nativeBuildInputs = [
     autoPatchelfHook
