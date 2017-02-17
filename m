From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnupg21: change patch src urls to permanent ones
Date: Fri, 17 Feb 2017 02:51:51 +0000
Message-ID: <22891.patch.f0b78c74e289@nixpkgs.nixlore.dev>
In-Reply-To: <22891@nixpkgs.nixlore.dev>
References: <22891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22891/commits/f0b78c74e289b9d7f5e77a5ca167d32ad2dc949c
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/21.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/gnupg/21.nix b/pkgs/tools/security/gnupg/21.nix
index 6ad6a2fe34f2..091408e82a1a 100644
--- a/pkgs/tools/security/gnupg/21.nix
+++ b/pkgs/tools/security/gnupg/21.nix
@@ -34,12 +34,12 @@ stdenv.mkDerivation rec {
     # TODO: Remove the following two patches on the next gnupg release after 2.1.18
     (fetchpatch {
       name = "scd-Backport-two-fixes-from-master";
-      url = "https://sources.debian.net/data/main/g/gnupg2/2.1.18-6/debian/patches/0028-scd-Backport-two-fixes-from-master.patch";
+      url = "https://anonscm.debian.org/git/pkg-gnupg/gnupg2.git/plain/debian/patches/0028-scd-Backport-two-fixes-from-master.patch?h=debian/2.1.18-6";
       sha256 = "01l2s4s7kp6j2f3qd371arq7pfphvncc9k1m63rqm0kyzy9jk20k";
     })
     (fetchpatch {
       name = "scd-Fix-use-case-of-PC-SC";
-      url = "https://sources.debian.net/data/main/g/gnupg2/2.1.18-6/debian/patches/0029-scd-Fix-use-case-of-PC-SC.patch";
+      url = "https://anonscm.debian.org/git/pkg-gnupg/gnupg2.git/plain/debian/patches/0029-scd-Fix-use-case-of-PC-SC.patch?h=debian/2.1.18-6";
       sha256 = "0lxqj614fialbqs2x0z13q5ikq2rc9xwphmkly179qs03d4mawsz";
     })
   ];
