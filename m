From: =?utf-8?q?Niklas_Th=C3=B6rne?= <notrupertthorne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clog-cli: init at 0.9.2
Date: Mon, 06 Mar 2017 10:21:15 +0000
Message-ID: <23551.patch.8d87f8addd47@nixpkgs.nixlore.dev>
In-Reply-To: <23551@nixpkgs.nixlore.dev>
References: <23551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23551/commits/8d87f8addd474c6e9d743fcf1346298509bd229b
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with maintainer information.
---
 lib/maintainers.nix                         | 1 +
 pkgs/development/tools/clog-cli/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index cd9ced5832fc..2e29e0f8429d 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -341,6 +341,7 @@
   notthemessiah = "Brian Cohen <brian.cohen.88@gmail.com>";
   np = "Nicolas Pouillard <np.nix@nicolaspouillard.fr>";
   nslqqq = "Nikita Mikhailov <nslqqq@gmail.com>";
+  nthorne = "Niklas Thörne <notrupertthorne@gmail.com>";
   obadz = "obadz <obadz-nixos@obadz.com>";
   ocharles = "Oliver Charles <ollie@ocharles.org.uk>";
   odi = "Oliver Dunkl <oliver.dunkl@gmail.com>";
diff --git a/pkgs/development/tools/clog-cli/default.nix b/pkgs/development/tools/clog-cli/default.nix
index 9cb2405a36fc..1d6ac8493f19 100644
--- a/pkgs/development/tools/clog-cli/default.nix
+++ b/pkgs/development/tools/clog-cli/default.nix
@@ -20,5 +20,6 @@ buildRustPackage rec {
     homepage = https://github.com/clog-tool/clog-cli;
     license = stdenv.lib.licenses.mit;
     platforms = stdenv.lib.platforms.linux;
+    maintainers = [stdenv.lib.maintainers.nthorne];
   };
 }
