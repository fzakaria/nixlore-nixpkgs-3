From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.relay: 0.62.0 -> 0.63.0
Date: Mon, 21 Dec 2026 09:43:35 +0000
Message-ID: <605406.patch.b9a4e603ef62@nixpkgs.nixlore.dev>
In-Reply-To: <605406@nixpkgs.nixlore.dev>
References: <605406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605406/commits/b9a4e603ef627c33ff294ccef45291c228c90599
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/relay/default.nix            | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
index d3bfcf75cbfe..820f7a284245 100644
--- a/pkgs/development/php-packages/relay/default.nix
+++ b/pkgs/development/php-packages/relay/default.nix
@@ -16,36 +16,36 @@
 }:
 
 let
-  version = "0.62.0";
+  version = "0.63.0";
   hashes = {
     "aarch64-darwin" = {
       platform = "darwin-arm64";
       hash = {
-        "8.1" = "sha256-yXB4ayxJ2d9guj8jmehFgGVOw0120TfEnIds6c1QNpM=";
-        "8.2" = "sha256-QgcUY0yQr8ub9LvbypP/jXwmX8GmhjOcNGJaoDZWtR4=";
-        "8.3" = "anmY2JV4uOJX231/otE22ly+ai2IFMBEyYSdH8l/EsY=";
-        "8.4" = "sha256-I5PJtj6HHRQsZW4UWMvcZS62QjNcMWdC+upvea35B2s=";
-        "8.5" = "IuU348qYfne0emKzsNJ42SViae4zIcp5t1AD+DveXFg=";
+        "8.1" = "sha256-RVp30SWsws9QusIuFtaAe/JciPow6gdfdboAn96UPrc=";
+        "8.2" = "sha256-X6QEUdcZ/iouBl0qphTZSiL2no+E5LWctNLN6ad1xis=";
+        "8.3" = "jVkZjjF5HGuGHkyTAgZN1jZ4jiLE+zT/56MzJsAxjnk=";
+        "8.4" = "sha256-zqnQlz45soAaskLNG/Lf8SHN4Sx7xqQX4C/ubMhRUA0=";
+        "8.5" = "nPgQ+J9/udL78GRe1aUX5WP8otlfgsdH6THh8Fd0inQ=";
       };
     };
     "aarch64-linux" = {
       platform = "debian-aarch64+libssl3";
       hash = {
-        "8.1" = "sha256-eUxR/IdQPfnF+m0QyNbGPxo3s/+jr+7LF6fX080xUEA=";
-        "8.2" = "sha256-dgGMYdhSG9upGIdM7ISv4zdcbwy3fnic5UmW45uk8U8=";
-        "8.3" = "sha256-AahOd2CM2IKLwKhwPRcEAms0fiEIBJ+0aIz3iJn7uH4=";
-        "8.4" = "jWKRmxb1pe20zqyldr61l2ZgxQy84EsGMXl3HD6J8mE=";
-        "8.5" = "ajEf6uF7HNC2x2Nk3Jho9Iy0ZbDWAiZie6neJv3C4b0=";
+        "8.1" = "sha256-w5BL8W6jH4vYR7QZt4jkT2DHJ02+fdQoHWKHCgiEyYw=";
+        "8.2" = "sha256-r60G6laAnFg0Bs9iOpNAIRK9nh7BEAJj2vnjOg82Zh0=";
+        "8.3" = "sha256-zdEe9RgIcljBI9CyGIilTErIHvg50Kd8ievhhw16nag=";
+        "8.4" = "wSVVYYI+n+HUw4Jth1Evn1by+r9vTxRD5bCd0V/gyho=";
+        "8.5" = "MeMZ8QcLOyXlv47/uvJGnmjiimICYrNauYApjEo80Yo=";
       };
     };
     "x86_64-linux" = {
       platform = "debian-x86-64+libssl3";
       hash = {
-        "8.1" = "sha256-5oVwrz5DSLnCpU5jZxr2Fsn82XqGEeoWu5mFmcEsirA=";
-        "8.2" = "sha256-0SyxF8Ggm0G7ZOND92LzighNGyu6tOltGvgnx/noznA=";
-        "8.3" = "sha256-cPejzN80In6ZXMKjx09/Mdz5MRuL7W2tXzyhxIxPmNg=";
-        "8.4" = "L3IBKvITo4TTEWc8DxpWSUJ5sQBrUSTp27ss0MUl4Es=";
-        "8.5" = "uXnTL5UhpsslbaydwOZUNi6RpUh2ZxR1JLa87lyU+IY=";
+        "8.1" = "sha256-pxrwh9OOTOts1kJtAXjXC9QhnfYdpcwgHFQCDmLWBP0=";
+        "8.2" = "sha256-fOmqua7OGFYPo2Nuii9c7bsjG4OoXjUkCEXYZWnoJXw=";
+        "8.3" = "sha256-j3JyBYr+B1uW7pr/tHwXcdHdc6xGeycnXg5FJ6ilXOU=";
+        "8.4" = "UIn7GEVjxDKUmTU+UJexJvbZwjzzhg9m2i+8yLMtEP8=";
+        "8.5" = "0KBsF8bHzXv/wkM4LU60zW6exWLmcJmyf2aCA2nWHzw=";
       };
     };
   };
