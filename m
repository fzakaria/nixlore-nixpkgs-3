From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ids: Add service user ids
Date: Sat, 23 Aug 2014 23:59:55 +0000
Message-ID: <3746.patch.301fdac439af@nixpkgs.nixlore.dev>
In-Reply-To: <3746@nixpkgs.nixlore.dev>
References: <3746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3746/commits/301fdac439afbd6b617dce2a4b53793cb458f6b9
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 99a33f68735c..7cfe6dec20fb 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -147,6 +147,13 @@
       riemann = 137;
       riemanndash = 138;
       radvd = 139;
+      tinc0 = 140;
+      tinc1 = 141;
+      tinc2 = 142;
+      tinc3 = 143;
+      tinc4 = 144;
+      radvd = 145;
+      dnsmasq = 146;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
