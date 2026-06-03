From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] schleuder: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:50 +0000
Message-ID: <527421.patch.d1f5fad3964e@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/d1f5fad3964ea1687771e22c3006c5c87fe85039
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schleuder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/schleuder/package.nix b/pkgs/by-name/sc/schleuder/package.nix
index 26ac51ddeedf..74ec166258ac 100644
--- a/pkgs/by-name/sc/schleuder/package.nix
+++ b/pkgs/by-name/sc/schleuder/package.nix
@@ -1,14 +1,14 @@
 {
   lib,
   bundlerApp,
-  ruby,
+  ruby_3_4,
   stdenv,
   bundlerUpdateScript,
   nixosTests,
 }:
 
 bundlerApp {
-  inherit ruby;
+  ruby = ruby_3_4;
 
   pname = "schleuder";
 
