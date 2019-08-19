From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/python-unshare/default.nix
Date: Mon, 19 Aug 2019 09:23:20 +0000
Message-ID: <66893.patch.1abd4781de1c@nixpkgs.nixlore.dev>
In-Reply-To: <66893@nixpkgs.nixlore.dev>
References: <66893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66893/commits/1abd4781de1c7856aa1507ebb738145cf3bbc40a
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/python-unshare/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-unshare/default.nix b/pkgs/development/python-modules/python-unshare/default.nix
index faffcad66a39..e6425c300478 100644
--- a/pkgs/development/python-modules/python-unshare/default.nix
+++ b/pkgs/development/python-modules/python-unshare/default.nix
@@ -7,7 +7,7 @@ buildPythonPackage rec {
   pname = "python-unshare";
   # pypi version doesn't support Python 3 and the package didn't update for a long time:
   # https://github.com/TheTincho/python-unshare/pull/8
-  version = "2018-05-20";
+  version = "unstable-2018-05-20";
 
   src = fetchFromGitHub {
     owner = "TheTincho";
