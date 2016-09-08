From: "Matt Billenstein" <matt@vazor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nginx module: update statsd to support 1.10.1 -- the zebrafishlabs github repo seems dead
Date: Thu, 08 Sep 2016 23:04:45 +0000
Message-ID: <18449.patch.ca60da803148@nixpkgs.nixlore.dev>
In-Reply-To: <18449@nixpkgs.nixlore.dev>
References: <18449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18449/commits/ca60da803148c0187c6ddfd6d39a22c5c191ad8d
X-GitHub-Login: mattbillenstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 743a7834c58f..955139ec6c71 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -121,10 +121,10 @@
 
   statsd = {
     src = fetchFromGitHub {
-      owner = "zebrafishlabs";
+      owner = "apcera";
       repo = "nginx-statsd";
-      rev = "b756a12abf110b9e36399ab7ede346d4bb86d691";
-      sha256 = "1psrb5v071idlplvbnaq904nlhqw1zrbw4aawfs278zcdmq67zn8";
+      rev = "2147d61dc31dd4865604be92349e6192a905d21a";
+      sha256 = "19s3kwjgf51jkwknh7cfi82p6kifl8rl146wxc3ijds12776ilsv";
     };
   };
 
