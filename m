From: "Matt Billenstein" <matt@vazor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nginx modules: update rtmp to 1.1.9 fixing build failures against 1.11.x
Date: Thu, 08 Sep 2016 23:04:47 +0000
Message-ID: <18449.patch.cba2dd00441a@nixpkgs.nixlore.dev>
In-Reply-To: <18449@nixpkgs.nixlore.dev>
References: <18449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18449/commits/cba2dd00441a4160a8adff52a899cea03f071bf6
X-GitHub-Login: mattbillenstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index dd211cf43da0..e5c53aec7260 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -15,8 +15,8 @@
     src = fetchFromGitHub {
       owner = "arut";
       repo = "nginx-rtmp-module";
-      rev = "v1.1.7";
-      sha256 = "0i0fa1znkj7cipy5nlkw4k40klhp9jzk28wxy2vrvd2jvh91x3ma";
+      rev = "v1.1.9";
+      sha256 = "19vqw1ba01m2wlncpycw9vj5n8741pv36hd3dy9jjdxwlzdjzyi5";
     };
   };
 
