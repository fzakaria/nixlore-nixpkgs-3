From: "nek0" <nek0@chelnok.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix missing semicolons
Date: Sun, 30 Sep 2018 01:42:35 +0000
Message-ID: <47546.patch.066790e762a2@nixpkgs.nixlore.dev>
In-Reply-To: <47546@nixpkgs.nixlore.dev>
References: <47546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47546/commits/066790e762a2fab27249b2edcc37c612dd6cf71a
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/empty-epsilon/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/empty-epsilon/default.nix b/pkgs/games/empty-epsilon/default.nix
index 845e646bf148..fcefc5989b0e 100644
--- a/pkgs/games/empty-epsilon/default.nix
+++ b/pkgs/games/empty-epsilon/default.nix
@@ -2,9 +2,9 @@
 
 let
 
-  major = "2018"
-  minor = "02"
-  patch = "15"
+  major = "2018";
+  minor = "02";
+  patch = "15";
 
   version = "${major}.${minor}.${patch}";
 
