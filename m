From: "Paul Woolcock" <pwoolcoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bad merge - remove propagatedBuildInputs
Date: Thu, 26 Jun 2014 15:40:31 +0000
Message-ID: <3097.patch.a540bea46e29@nixpkgs.nixlore.dev>
In-Reply-To: <3097@nixpkgs.nixlore.dev>
References: <3097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3097/commits/a540bea46e29a39f46d27daf6cf608538430f22f
X-GitHub-Login: pwoolcoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index efbd7509864a..6e284bf307cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7752,7 +7752,6 @@ rec {
 
     doCheck = false;
     buildInputs = [ pythonPackages.pytz ];
-    propagatedBuildInputs = [ pythonPackages.pytz ];
 
     meta = {
       homepage = "https://github.com/regebro/tzlocal";
