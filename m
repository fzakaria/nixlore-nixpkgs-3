From: =?utf-8?q?Tomasz_Czy=C5=BC?= <tomasz.czyz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mailpile: 0.4.1 -> 0.5.2
Date: Tue, 21 Feb 2017 21:28:38 +0000
Message-ID: <23058.patch.d9657b3ba3d0@nixpkgs.nixlore.dev>
In-Reply-To: <23058@nixpkgs.nixlore.dev>
References: <23058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23058/commits/d9657b3ba3d0dd55e8bbdc1a4daedc05788050e9
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/mailpile/default.nix             | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
index 05fea05fd14e..d210cca64fe8 100644
--- a/pkgs/applications/networking/mailreaders/mailpile/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailpile/default.nix
@@ -2,12 +2,12 @@
 
 python2Packages.buildPythonApplication rec {
   name = "mailpile-${version}";
-  version = "0.4.1";
+  version = "0.5.2";
 
   src = fetchgit {
-    url = "git://github.com/pagekite/Mailpile";
+    url = "git://github.com/mailpile/Mailpile";
     rev = "refs/tags/${version}";
-    sha256 = "118b5zwfwmzj38p0mkj3r1s09jxg8x38y0a42b21imzpmli5vpb5";
+    sha256 = "1d2b776x9134sv67pylfkvf1dd4vs5pvgrngpmshrsjgsib13dx5";
   };
 
   patchPhase = ''
