From: "Alexandre Peyroux" <alex@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmTools.diskImageFuns.debian9x86_64: update source url
Date: Sat, 02 May 2020 11:49:08 +0000
Message-ID: <86575.patch.26d4764a5fca@nixpkgs.nixlore.dev>
In-Reply-To: <86575@nixpkgs.nixlore.dev>
References: <86575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86575/commits/26d4764a5fca8d3670921c73fa8551b453888873
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index f86e33713840..b4d5f03c11ce 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1030,11 +1030,11 @@ rec {
     };
 
     debian9x86_64 = {
-      name = "debian-9.8-stretch-amd64";
-      fullName = "Debian 9.8 Stretch (amd64)";
+      name = "debian-9.12-stretch-amd64";
+      fullName = "Debian 9.12 Stretch (amd64)";
       packagesList = fetchurl {
-        url = "http://snapshot.debian.org/archive/debian/20190503T090946Z/dists/stretch/main/binary-amd64/Packages.xz";
-        sha256 = "01q00nl47p12n7wx0xclx59wf3zlkzrgj3zxpshyvb91xdnw5sh6";
+        url = "mirror://debian/dists/stretch/main/binary-amd64/Packages.xz";
+        sha256 = "00950vx4xqi69li4f2r29yxl3gn1dhbvwlqrkr7ck6vjwb2q927c";
       };
       urlPrefix = "mirror://debian";
       packages = commonDebianPackages;
