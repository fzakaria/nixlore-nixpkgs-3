From: =?utf-8?q?St=C3=A9phane_Jourdois?= <sjourdois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: IOKit: add impure /usr/lib/libenergytrace.dylib
Date: Tue, 10 Nov 2015 23:03:33 +0000
Message-ID: <10951.patch.cc81cc102cb6@nixpkgs.nixlore.dev>
In-Reply-To: <10951@nixpkgs.nixlore.dev>
References: <10951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10951/commits/cc81cc102cb61f8211350f0df9ade1695a481520
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/impure-deps.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix b/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix
index 94152d1628d8..7d36cd824cc6 100644
--- a/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix
@@ -12,6 +12,7 @@ rec {
   ];
   IOKit = [
     "/System/Library/Frameworks/IOKit.framework"
+    "/usr/lib/libenergytrace.dylib"
   ];
   JavaScriptCore = [
     "/System/Library/Frameworks/JavaScriptCore.framework"
