From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] scrapy: 1.1.2 -> 1.3.1
Date: Thu, 09 Feb 2017 16:57:53 +0000
Message-ID: <22593.patch.c10b0e7bc4b0@nixpkgs.nixlore.dev>
In-Reply-To: <22593@nixpkgs.nixlore.dev>
References: <22593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22593/commits/c10b0e7bc4b001da7d0530765ba84c79f9432530
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d40fa0821079..12d59d9847c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31004,7 +31004,7 @@ EOF
 
   scrapy = buildPythonPackage rec {
     name = "Scrapy-${version}";
-    version = "1.1.2";
+    version = "1.3.1";
 
     buildInputs = with self; [ pkgs.glibcLocales mock pytest botocore testfixtures pillow ];
     propagatedBuildInputs = with self; [
@@ -31020,7 +31020,7 @@ EOF
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/S/Scrapy/${name}.tar.gz";
-      sha256 = "a0a8c7bccbd598d2731ec9f267b8efbd8fb99767f826f8f2924a5610707a03d4";
+      sha256 = "0s5qkxwfq842maxjd2j82ldp4dyb70kla3z5rr56z0p7ig53cbvk";
     };
 
     meta = {
