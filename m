From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/73] feat: cinnamon scope
Date: Tue, 26 Nov 2019 03:10:19 +0000
Message-ID: <74242.patch.f7c8459f387f@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/f7c8459f387f0b92005f370d6574a37af8981708
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/default.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 pkgs/desktops/cinnamon/default.nix

diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
new file mode 100644
index 000000000000..20a878435821
--- /dev/null
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -0,0 +1,20 @@
+{ newScope }:
+
+let
+  callPackage = newScope self;
+
+  self = rec {
+
+
+
+    basePackages = [
+
+    ];
+
+    extraPackages = [
+
+    ];
+
+  };
+
+in self
