From: "bitmappergit" <30481775+bitmappergit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dart: 1.24.3 -> 2.0.0
Date: Tue, 11 Sep 2018 17:46:28 +0000
Message-ID: <46533.patch.6d6053ebe772@nixpkgs.nixlore.dev>
In-Reply-To: <46533@nixpkgs.nixlore.dev>
References: <46533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46533/commits/6d6053ebe7728c8babbdddc7e7a82565858e26f2
X-GitHub-Login: bitmappergit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated Dart SDK versions in all-packages.nix. Added missing double quote.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c22a2ecbb37c..90a0be89e09e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22247,7 +22247,7 @@ with pkgs;
   spdlog = spdlog_1;
 
   dart = callPackage ../development/interpreters/dart { };
-  dart_stable = dart.override { version = "2.0.0; };
+  dart_stable = dart.override { version = "2.0.0"; };
   dart_old = dart.override { version = "1.24.3"; };
   dart_dev = dart.override { version = "2.0.0-dev.26.0"; };
 
