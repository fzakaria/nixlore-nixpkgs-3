From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ingen: update 5675->5769
Date: Mon, 16 Nov 2015 11:10:26 +0000
Message-ID: <11046.patch.4aa25f71695d@nixpkgs.nixlore.dev>
In-Reply-To: <11046@nixpkgs.nixlore.dev>
References: <11046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11046/commits/4aa25f71695d1d9e9ca1af5823d30f854aea4055
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ingen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/ingen/default.nix b/pkgs/applications/audio/ingen/default.nix
index ab8f7af1bd55..8a0bdc857b15 100644
--- a/pkgs/applications/audio/ingen/default.nix
+++ b/pkgs/applications/audio/ingen/default.nix
@@ -5,12 +5,12 @@
 
 stdenv.mkDerivation  rec {
   name = "ingen-svn-${rev}";
-  rev = "5675";
+  rev = "5769";
 
   src = fetchsvn {
     url = "http://svn.drobilla.net/lad/trunk/ingen";
     rev = rev;
-    sha256 = "1dk56rzbc0rwlbzr90rv8bh5163xwld32nmkvcz7ajfchi4fnv86";
+    sha256 = "1d7kp2b0jsbfg6c3cs9fiyd0k3d8y0k4qwzp51pvwv8g0dgnkg6f";
   };
 
   buildInputs = [
