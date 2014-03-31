From: "Vladimir Kirillov" <proger@wilab.org.ua>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove the unbreak-syntax-highlight hack
Date: Mon, 31 Mar 2014 07:43:00 +0000
Message-ID: <2080.patch.f733eb899a44@nixpkgs.nixlore.dev>
In-Reply-To: <2080@nixpkgs.nixlore.dev>
References: <2080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2080/commits/f733eb899a448115a3feadf67018b9d17d55b1c7
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 66c28e8b61cc..d87eb45dc697 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1837,7 +1837,6 @@ rec {
     propagatedBuildInputs = [ pythonPackages.pycurl ];
 
   });
-  # */
 
   logilab_astng = buildPythonPackage rec {
     name = "logilab-astng-0.24.3";
