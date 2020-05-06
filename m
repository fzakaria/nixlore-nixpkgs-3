From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] themix-gui: 1.13.2.1 -> 1.13.3
Date: Wed, 06 May 2020 04:52:49 +0000
Message-ID: <87054.patch.962b4c12f6b3@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/962b4c12f6b32fa630f8aab489ff780f42f4b95c
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/themix/gui/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/themix/gui/unwrapped.nix b/pkgs/applications/misc/themix/gui/unwrapped.nix
index 2d93ac7032e1..be61aa2e8fff 100644
--- a/pkgs/applications/misc/themix/gui/unwrapped.nix
+++ b/pkgs/applications/misc/themix/gui/unwrapped.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "themix-gui";
-  version = "1.13.2.1";
+  version = "1.13.3";
 
   src = fetchFromGitHub {
     owner = "themix-project";
     repo = "oomox";
     rev = version;
-    sha256 = "07lq5bmhbpnf9nqsn6krfgc1inyzpmmzwkmckjajghg44mhcwvvi";
+    sha256 = "0j45cb34vsxx4azjidbrv5pm65asgmrzksl07b0xik5c3hvc2ksr";
   };
 
   patches = [ ./oomox_root.patch ];
