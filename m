From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openraPackages.engines.bleed: fix hash
Date: Mon, 20 May 2019 11:51:57 +0000
Message-ID: <61749.patch.92ba38dbb320@nixpkgs.nixlore.dev>
In-Reply-To: <61749@nixpkgs.nixlore.dev>
References: <61749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61749/commits/92ba38dbb320dc5acb74fc71c2a0f630f678c764
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openra/engines.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/openra/engines.nix b/pkgs/games/openra/engines.nix
index a6eb363dcb7d..2bdbce6d939d 100644
--- a/pkgs/games/openra/engines.nix
+++ b/pkgs/games/openra/engines.nix
@@ -36,6 +36,6 @@ in {
   bleed = buildUpstreamOpenRAEngine {
     version = "8ee1102";
     rev = "8ee11028d72cde7556b31d45f556b40be65b4b70";
-    sha256 = "19fjzwgmfdf832c6b1x885kaiyck03kpiba0qpsxvps04i7b3vj4";
+    sha256 = "0f1fpf37ms8d7fhlh3rjzsxsk9w23iyi3phs2i7g561292d5rk3l";
   };
 }
