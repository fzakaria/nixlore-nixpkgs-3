From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elisa: 19.12.3 -> 20.03.90
Date: Sun, 05 Apr 2020 14:35:39 +0000
Message-ID: <84360.patch.3cd2599f978b@nixpkgs.nixlore.dev>
In-Reply-To: <84360@nixpkgs.nixlore.dev>
References: <84360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84360/commits/3cd2599f978be9c3107237e58da4ea064395b3fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/elisa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/elisa/default.nix b/pkgs/applications/audio/elisa/default.nix
index 1d56ce089d90..99cd85fdd71a 100644
--- a/pkgs/applications/audio/elisa/default.nix
+++ b/pkgs/applications/audio/elisa/default.nix
@@ -7,13 +7,13 @@
 
 mkDerivation rec {
   pname = "elisa";
-  version = "19.12.3";
+  version = "20.03.90";
 
   src = fetchFromGitHub {
     owner  = "KDE";
     repo   = "elisa";
     rev    = "v${version}";
-    sha256 = "0s1sixkrx4czckzg0llkrbp8rp397ljsq1c309z23m277jsmnnb6";
+    sha256 = "0ql6rd7988d4r7mg4fg3hlyq1k1jzra4qcb1f7sil9kv27mkchgi";
   };
 
   buildInputs = [ vlc ];
