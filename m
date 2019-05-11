From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ropper: update license to bsd3
Date: Sat, 11 May 2019 15:42:56 +0000
Message-ID: <61303.patch.8ceabe5a5aa2@nixpkgs.nixlore.dev>
In-Reply-To: <61303@nixpkgs.nixlore.dev>
References: <61303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61303/commits/8ceabe5a5aa2ee8c713e7dcee4eb71b0ce474469
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ropper was relicensed to BSD 3-Clause. See:
https://github.com/sashs/Ropper/commit/b8171300096b086495b6d17f9e046b9aee6f829d
---
 pkgs/development/python-modules/ropper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ropper/default.nix b/pkgs/development/python-modules/ropper/default.nix
index 3497379c36e5..7b07bf3ff059 100644
--- a/pkgs/development/python-modules/ropper/default.nix
+++ b/pkgs/development/python-modules/ropper/default.nix
@@ -25,7 +25,7 @@ buildPythonApplication rec {
   propagatedBuildInputs = [ capstone filebytes ];
   meta = with stdenv.lib; {
     homepage = https://scoding.de/ropper/;
-    license = licenses.gpl2;
+    license = licenses.bsd3;
     description = "Show information about files in different file formats";
     maintainers = with maintainers; [ bennofs ];
   };
