From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] modified: pkgs/top-level/all-packages.nix
Date: Sun, 12 Feb 2017 19:41:46 +0000
Message-ID: <22711.patch.bfe1895b0b05@nixpkgs.nixlore.dev>
In-Reply-To: <22711@nixpkgs.nixlore.dev>
References: <22711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22711/commits/bfe1895b0b05775c7e79f63929b38a488e1bd8c4
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a929ed2367e..7f7cbbc57884 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6141,6 +6141,7 @@ with pkgs;
     pythonPackages = python2Packages;
   };
   buildbot-worker = callPackage ../development/tools/build-managers/buildbot/worker.nix {
+
     pythonPackages = python2Packages;
   };
   buildbot-plugins = callPackage ../development/tools/build-managers/buildbot/plugins.nix {
