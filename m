From: "Marius Bergmann" <marius@yeai.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi: 5.6.30 -> 5.7.20
Date: Fri, 09 Mar 2018 07:28:42 +0000
Message-ID: <36612.patch.271fab09b818@nixpkgs.nixlore.dev>
In-Reply-To: <36612@nixpkgs.nixlore.dev>
References: <36612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36612/commits/271fab09b81806855dff1f3d5cdceac0cb6bb288
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index 040a2ece303f..fc6bba4a23bd 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   name = "unifi-controller-${version}";
-  version = "5.6.30";
+  version = "5.7.20";
 
   src = fetchurl {
     url = "https://dl.ubnt.com/unifi/${version}/unifi_sysvinit_all.deb";
-    sha256 = "083bh29i7dpn0ajc6h584vhkybiavnln3xndpb670chfrbywxyj4";
+    sha256 = "1ylj4i5mcv6z9n32275ccdf1rqk74zilqsih3r6xzhm30pxrd8dd";
   };
 
   buildInputs = [ dpkg ];
