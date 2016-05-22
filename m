From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! fixup! khal: 0.7.0 -> 0.8.2
Date: Sun, 22 May 2016 16:35:02 +0000
Message-ID: <15625.patch.2dff535bca86@nixpkgs.nixlore.dev>
In-Reply-To: <15625@nixpkgs.nixlore.dev>
References: <15625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15625/commits/2dff535bca8601a88be96bd172e3f6a1ca778d00
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/khal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
index a4431fceb826..1d2743b59989 100644
--- a/pkgs/applications/misc/khal/default.nix
+++ b/pkgs/applications/misc/khal/default.nix
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication rec {
     pkginfo
     freezegun
   ];
-  buildInputs = with python3Packages; [ setuptools_scm ];
+  buildInputs = with python3Packages; [ setuptools_scm pytest ];
 
   checkPhase = ''
     py.test
