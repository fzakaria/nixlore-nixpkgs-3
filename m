From: "Matt Billenstein" <matt@vazor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nginx modules: update ngx_devel_kit to 0.3.0
Date: Thu, 08 Sep 2016 23:04:46 +0000
Message-ID: <18449.patch.6ce8575a2e16@nixpkgs.nixlore.dev>
In-Reply-To: <18449@nixpkgs.nixlore.dev>
References: <18449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18449/commits/6ce8575a2e16a154ea4d74e0dfd8793706f215a5
X-GitHub-Login: mattbillenstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 955139ec6c71..dd211cf43da0 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -72,8 +72,8 @@
     src = fetchFromGitHub {
       owner = "simpl";
       repo = "ngx_devel_kit";
-      rev = "v0.2.19";
-      sha256 = "1cqcasp4lc6yq5pihfcdw4vp4wicngvdc3nqg3bg52r63c1qrz76";
+      rev = "v0.3.0";
+      sha256 = "1br1997zqsjcb1aqm6h6xmi5yx7akxk0qvk8wxc0fnvmyhgzxgx0";
     };
   };
 
