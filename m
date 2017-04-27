From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos tests: remove grsecurity
Date: Thu, 27 Apr 2017 18:56:48 +0000
Message-ID: <25277.patch.c7a34a21bdb9@nixpkgs.nixlore.dev>
In-Reply-To: <25277@nixpkgs.nixlore.dev>
References: <25277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25277/commits/c7a34a21bdb96f70cc251ae433d9d5f3a0ea6fd7
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 0fec97b9c27e..1c282bfea4f5 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -248,7 +248,6 @@ in rec {
   tests.gocd-server = callTest tests/gocd-server.nix {};
   tests.gnome3 = callTest tests/gnome3.nix {};
   tests.gnome3-gdm = callTest tests/gnome3-gdm.nix {};
-  tests.grsecurity = callTest tests/grsecurity.nix {};
   tests.hibernate = callTest tests/hibernate.nix {};
   tests.hound = callTest tests/hound.nix {};
   tests.i3wm = callTest tests/i3wm.nix {};
