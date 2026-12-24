From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/teams: add xr team
Date: Thu, 24 Dec 2026 16:13:09 +0000
Message-ID: <606966.patch.b3dffac6c4f7@nixpkgs.nixlore.dev>
In-Reply-To: <606966@nixpkgs.nixlore.dev>
References: <606966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606966/commits/b3dffac6c4f73bdcc72feff0adf8f08ebf615da2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit afca5d3bc64cd00e951a7e32e689260740a68174)
---
 maintainers/team-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index e6873a62ad89..4fee57268472 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -812,6 +812,10 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  xr = {
+    github = "xr";
+  };
+
   zig = {
     members = [
       RossComputerGuy
