From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] baloo: baloo-monitor removed
Date: Wed, 21 Oct 2015 14:30:49 +0000
Message-ID: <10514.patch.acc6b8417ef6@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514/commits/acc6b8417ef671e918c048b5cb300cce2e4995de
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks-5.15/baloo.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks-5.15/baloo.nix b/pkgs/development/libraries/kde-frameworks-5.15/baloo.nix
index ce8a7a40e3d7..adfe7894f8da 100644
--- a/pkgs/development/libraries/kde-frameworks-5.15/baloo.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.15/baloo.nix
@@ -18,7 +18,6 @@ kdeFramework {
     wrapKDEProgram "$out/bin/balooctl"
     wrapKDEProgram "$out/bin/baloosearch"
     wrapKDEProgram "$out/bin/balooshow"
-    wrapKDEProgram "$out/bin/baloo-monitor"
   '';
   meta = {
     maintainers = [ lib.maintainers.ttuegel ];
