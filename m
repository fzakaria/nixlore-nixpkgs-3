From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] wip
Date: Fri, 10 Nov 2017 02:23:20 +0000
Message-ID: <31463.patch.ad522f169f4c@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/ad522f169f4c392b8f2d356b96012b5b155afff2
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/manual-config.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 5c5592e0e46c..ee037cfeeb04 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -5,7 +5,9 @@
 , writeTextFile, ubootTools
 # , callPackage
 
-# in fact this should be a set like https://github.com/NixOS/nixpkgs/issues/24388
+# in fact this refers to a system (see lib/systems/examples.nix) and not a "platform"
+# since this sometimes call
+# should be a set like https://github.com/NixOS/nixpkgs/issues/24388
 , hostPlatform
 }:
 
