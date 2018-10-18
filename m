From: "hark" <hark@puscii.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fix maintainer
Date: Thu, 18 Oct 2018 20:43:30 +0000
Message-ID: <48684.patch.df7eb2d1115d@nixpkgs.nixlore.dev>
In-Reply-To: <48684@nixpkgs.nixlore.dev>
References: <48684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48684/commits/df7eb2d1115d9dd17d6630967c8d4ca306e00cd4
X-GitHub-Login: whohoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 6 ++++++
 pkgs/tools/audio/jack-tools/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e60280f30ebe..34a52c802f24 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4787,4 +4787,10 @@
     github = "zzamboni";
     name = "Diego Zamboni";
   };
+  hark = {
+    email = "hark@puscii.nl";
+    github = "whohoho";
+    name = "hark";
+  };
+
 }
diff --git a/pkgs/tools/audio/jack-tools/default.nix b/pkgs/tools/audio/jack-tools/default.nix
index d4d05b56ade0..41fd148c36fd 100644
--- a/pkgs/tools/audio/jack-tools/default.nix
+++ b/pkgs/tools/audio/jack-tools/default.nix
@@ -67,6 +67,6 @@ stdenv.mkDerivation rec {
     homepage = http://rd.slavepianos.org/r/d/darcsweb.cgi?r=rju;
     description = "jackd utilities";
     license = stdenv.lib.licenses.gpl3;
-    maintainers = with stdenv.lib.maintainers; [ ikervagyok fpletz ];
+    maintainers = with stdenv.lib.maintainers; [ hark ];
   };
 }
