From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/35] qterminal: init at 0.7.0
Date: Mon, 03 Oct 2016 22:26:17 +0000
Message-ID: <19212.patch.5fdc3646e38b@nixpkgs.nixlore.dev>
In-Reply-To: <19212@nixpkgs.nixlore.dev>
References: <19212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19212/commits/5fdc3646e38b5694d1b0954f8e5e97b49187ed26
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
index b847e5ef94bd..ad5bed349dbd 100644
--- a/pkgs/desktops/lxqt/default.nix
+++ b/pkgs/desktops/lxqt/default.nix
@@ -54,4 +54,7 @@ let
     lxqt-runner = callPackage ./core/lxqt-runner { };
     pcmanfm-qt = callPackage ./core/pcmanfm-qt { };
 
+    ### OPTIONAL
+    qterminal = callPackage ./optional/qterminal { };
+
 in self
