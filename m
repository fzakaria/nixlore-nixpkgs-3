From: "Fritz Otlinghaus" <scriptkiddi@fap-studios.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update default.nix
Date: Thu, 22 Nov 2018 06:09:43 +0000
Message-ID: <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
In-Reply-To: <50911@nixpkgs.nixlore.dev>
References: <50911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50911/commits/c1e95a3efb898edbc75f56136ca5a4f596d5952c
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/instant-messengers/sky/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/sky/default.nix b/pkgs/applications/networking/instant-messengers/sky/default.nix
index cdf6ab8d8453..a90acc8eae3b 100644
--- a/pkgs/applications/networking/instant-messengers/sky/default.nix
+++ b/pkgs/applications/networking/instant-messengers/sky/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   unpackCmd = "ar x $curSrc; tar -xf data.tar.xz";
   src = fetchurl {
     url = "https://tel.red/repos/ubuntu/pool/non-free/sky_${version_major + "-" + version_minor}ubuntu+xenial_amd64.deb";
-    sha256 = "18s22jghrwckw0rqj8zc6w0v9mwvl6c7q4bcyrd6yz3wpszb7j7w";
+    sha256 = "0b3j90km3rp5bgaklxw881g0gcy09mqzbhjdfrq4s2np026ql3d9";
   };
   buildInputs = [ 
     file
