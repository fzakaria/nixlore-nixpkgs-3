From: "Luke Clifton" <ltclifton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Changed group id to match user id
Date: Sun, 28 Dec 2014 09:44:50 +0000
Message-ID: <5487.patch.3c8914f94ead@nixpkgs.nixlore.dev>
In-Reply-To: <5487@nixpkgs.nixlore.dev>
References: <5487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5487/commits/3c8914f94ead5245b2495a0229730fa7e3f17308
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index df82bc8b8901..4471ed46de50 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -272,6 +272,7 @@
       jenkins = 109;
       systemd-journal-gateway = 110;
       notbit = 111;
+      btsync = 113;
       monetdb = 115;
       foundationdb = 118;
       newrelic = 119;
@@ -310,7 +311,6 @@
       kubernetes = 158;
       fleet = 159;
       gitlab = 160;
-      btsync = 161;
 
       # When adding a gid, make sure it doesn't match an existing uid. And don't use gids above 399!
 
