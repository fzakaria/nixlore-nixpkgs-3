From: "Fritz Otlinghaus" <scriptkiddi@fap-studios.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update default.nix
Date: Thu, 22 Nov 2018 06:09:42 +0000
Message-ID: <50911.patch.65a55bfdb588@nixpkgs.nixlore.dev>
In-Reply-To: <50911@nixpkgs.nixlore.dev>
References: <50911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50911/commits/65a55bfdb588de2b43be753835f76f0aa5626205
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/instant-messengers/sky/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/sky/default.nix b/pkgs/applications/networking/instant-messengers/sky/default.nix
index 54477359d667..cdf6ab8d8453 100644
--- a/pkgs/applications/networking/instant-messengers/sky/default.nix
+++ b/pkgs/applications/networking/instant-messengers/sky/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   name = "sky-${version}";
   unpackCmd = "ar x $curSrc; tar -xf data.tar.xz";
   src = fetchurl {
-    url = "https://tel.red/repos/ubuntu/pool/non-free/sky_${version_major + "-" + version_minor}ubuntu+artful_amd64.deb";
+    url = "https://tel.red/repos/ubuntu/pool/non-free/sky_${version_major + "-" + version_minor}ubuntu+xenial_amd64.deb";
     sha256 = "18s22jghrwckw0rqj8zc6w0v9mwvl6c7q4bcyrd6yz3wpszb7j7w";
   };
   buildInputs = [ 
