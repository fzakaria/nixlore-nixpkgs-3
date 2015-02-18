From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab: fix checksum
Date: Wed, 18 Feb 2015 12:54:35 +0000
Message-ID: <6434.patch.c6e0178d40a7@nixpkgs.nixlore.dev>
In-Reply-To: <6434@nixpkgs.nixlore.dev>
References: <6434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6434/commits/c6e0178d40a76b606ae83884e7e3e844de43e22b
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitlab/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index 34a7c601cac4..4f75bb94a299 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -7,7 +7,7 @@ let
     url = "https://github.com/gitlabhq/gitlabhq.git";
     rev = "477743a154e85c411e8a533980abce460b5669fc";
     fetchSubmodules = false;
-    sha256 = "0jl1w9d46v8hc27h9s380ha07m3fd2zpflj4q9vywwcf570ahj7x";
+    sha256 = "1gk77j886w6zvw5cawpgja6f87qirmjx7y4g5i3psxm4j67llxdp";
   };
 
   env = bundlerEnv {
