From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarp: 4.0.2 -> 4.1.0
Date: Thu, 17 Dec 2026 21:25:17 +0000
Message-ID: <603938.patch.5bbe394ee56e@nixpkgs.nixlore.dev>
In-Reply-To: <603938@nixpkgs.nixlore.dev>
References: <603938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603938/commits/5bbe394ee56e5dc62334594290d5dc3236fd1408
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yarp/package.nix b/pkgs/by-name/ya/yarp/package.nix
index 4df5367c9723..a5c463e7df2a 100644
--- a/pkgs/by-name/ya/yarp/package.nix
+++ b/pkgs/by-name/ya/yarp/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yarp";
-  version = "4.0.2";
+  version = "4.1.0";
   src = fetchFromGitHub {
     owner = "robotology";
     repo = "yarp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-psXd+7BqK8/OvK459i3m2+0rwYgi0bu7bgaLXgL3xmo=";
+    hash = "sha256-c3LOy6jp8QuqiPrQMWX5Z+0Y/d68KydtFcOK0EbNCWU=";
   };
 
   nativeBuildInputs = [ cmake ];
