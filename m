From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.datadog_trace: 2.1.2 -> 2.1.3
Date: Sat, 02 Jan 2027 12:50:37 +0000
Message-ID: <610537.patch.70a78940d3cc@nixpkgs.nixlore.dev>
In-Reply-To: <610537@nixpkgs.nixlore.dev>
References: <610537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610537/commits/70a78940d3ccd05ca1359f0a74a33fda221636fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102125037.prZe6QbX19jigncXmXZ_iSyJc0y8coElNhk5vbFIWx8@z>

---
 pkgs/development/php-packages/datadog_trace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index 6c67de2b3a93..640879c1cc1f 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -18,14 +18,14 @@
 
 buildPecl (finalAttrs: {
   pname = "ddtrace";
-  version = "2.1.2";
+  version = "2.1.3";
 
   src = fetchFromGitHub {
     owner = "DataDog";
     repo = "dd-trace-php";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-x/9lAXefiCTNZNDpWv5EZekguU3Ee7YACZ6LaGcRYXc=";
+    hash = "sha256-+I5lDhVhbsPVungZbqtXE34AvfC1c/OnX1uIwOGlgWs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
