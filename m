From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] forkstat: 0.01.13 -> 0.01.14 (#18076)
Date: Fri, 07 Oct 2016 08:53:50 +0000
Message-ID: <19319.patch.6b642c7b5c44@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/6b642c7b5c440cd12a3df413bd71430efbd00f72
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/forkstat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/forkstat/default.nix b/pkgs/os-specific/linux/forkstat/default.nix
index 3a253003e8e1..a0478af912c8 100644
--- a/pkgs/os-specific/linux/forkstat/default.nix
+++ b/pkgs/os-specific/linux/forkstat/default.nix
@@ -2,10 +2,10 @@
 
 stdenv.mkDerivation rec {
   name = "forkstat-${version}";
-  version = "0.01.13";
+  version = "0.01.14";
   src = fetchurl {
     url = "http://kernel.ubuntu.com/~cking/tarballs/forkstat/forkstat-${version}.tar.gz";
-    sha256 = "12dmqpv0q3x166sya93rhcj7vs4868x7y7lwfwv9l54hhirpamhq";
+    sha256 = "0yj3mhf9b2nm8fnz4vf2fqdd8417g30p2sgv3ilq3zwy4hbg9bav";
   };
   installFlags = [ "DESTDIR=$(out)" ];
   postInstall = ''
