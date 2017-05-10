From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openmvs: init at unstable-2017-05-01
Date: Wed, 10 May 2017 12:33:15 +0000
Message-ID: <25672.patch.ae415af7840a@nixpkgs.nixlore.dev>
In-Reply-To: <25672@nixpkgs.nixlore.dev>
References: <25672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25672/commits/ae415af7840a69a58697292948945a75ed8d49ec
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/openmvs/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
index a2f5ebbbeae2..177f8ca25649 100644
--- a/pkgs/applications/science/misc/openmvs/default.nix
+++ b/pkgs/applications/science/misc/openmvs/default.nix
@@ -3,8 +3,7 @@
 , gmp, mpfr, glog, google-gflags, libjpeg_turbo }:
 
 stdenv.mkDerivation rec {
-  version = "a3b3600";
-  name = "openmvs-${version}";
+  name = "openmvs-unstable-2017-05-01";
 
   src = fetchFromGitHub {
     owner = "cdcseacave";
