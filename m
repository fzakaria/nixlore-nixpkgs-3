From: "James Cook" <james.cook@utoronto.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] apt-offline: set platforms
Date: Wed, 26 Feb 2014 05:35:21 +0000
Message-ID: <1837.patch.727c8981ad9a@nixpkgs.nixlore.dev>
In-Reply-To: <1837@nixpkgs.nixlore.dev>
References: <1837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1837/commits/727c8981ad9ab17e258c27c6b33b311ed66a0476
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/apt-offline/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/apt-offline/default.nix b/pkgs/tools/misc/apt-offline/default.nix
index 7c1c65af6c3f..7c778fe38a1e 100644
--- a/pkgs/tools/misc/apt-offline/default.nix
+++ b/pkgs/tools/misc/apt-offline/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     description = "offline APT package manager";
     license = licenses.gpl3;
     maintainers = [ maintainers.falsifian ];
+    platforms = platforms.all;
   };
 }
