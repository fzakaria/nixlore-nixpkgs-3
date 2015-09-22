From: "Hoang Xuan Phu" <phuhimself@phunehehe.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginx: bump lua module to fix build error (https://github.com/openresty/lua-nginx-module/pull/500)
Date: Tue, 22 Sep 2015 05:10:46 +0000
Message-ID: <9997.patch.942d2798c595@nixpkgs.nixlore.dev>
In-Reply-To: <9997@nixpkgs.nixlore.dev>
References: <9997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9997/commits/942d2798c595f4979b67bbbcc6a005c7735c9419
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/unstable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/unstable.nix b/pkgs/servers/http/nginx/unstable.nix
index e988e8192fc6..580f12b30048 100644
--- a/pkgs/servers/http/nginx/unstable.nix
+++ b/pkgs/servers/http/nginx/unstable.nix
@@ -61,8 +61,8 @@ let
   lua-ext = fetchFromGitHub {
     owner = "openresty";
     repo = "lua-nginx-module";
-    rev = "v0.9.12";
-    sha256 = "0r07q1n3nvi7m3l8zk7nfk0z9kjhqknav61ys9lshh2ylsmz1lf4";
+    rev = "v0.9.16";
+    sha256 = "0dvdam228jhsrayb22ishljdkgib08bakh8ygn84sq0c2xbidzlp";
   };
 
 in
