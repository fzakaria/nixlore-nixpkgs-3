From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnspec: 14.20.1 -> 14.24.0
Date: Sun, 27 Dec 2026 11:09:10 +0000
Message-ID: <608002.patch.0646ae92b531@nixpkgs.nixlore.dev>
In-Reply-To: <608002@nixpkgs.nixlore.dev>
References: <608002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608002/commits/0646ae92b531a4ab55c729b657b1f9067eeb8e6f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mondoohq/cnspec/compare/v14.20.1...v14.24.0

Changelog: https://github.com/mondoohq/cnspec/releases/tag/v14.24.0
---
 pkgs/by-name/cn/cnspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cn/cnspec/package.nix b/pkgs/by-name/cn/cnspec/package.nix
index 1f8089f7f339..05c7564b64f2 100644
--- a/pkgs/by-name/cn/cnspec/package.nix
+++ b/pkgs/by-name/cn/cnspec/package.nix
@@ -9,18 +9,18 @@
 
 buildGo127Module (finalAttrs: {
   pname = "cnspec";
-  version = "14.20.1";
+  version = "14.24.0";
 
   src = fetchFromGitHub {
     owner = "mondoohq";
     repo = "cnspec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BfWIGLXfKdU2YMVaeuXrgXh3wKenw7ff6fPDbc++fOI=";
+    hash = "sha256-TcCau4H2oRafxuEsOmVOwt6pFUCsguipp6LWa45xfLs=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-IRmdfLO49v7B16EqUwQbaCVQB50uBVpaMPgQfqR+Iio=";
+  vendorHash = "sha256-Bpv9VrK3gDqDJfbD2Bvc+0bFQLlImM7hVbkRLPIfb/8=";
 
   subPackages = [ "apps/cnspec" ];
 
