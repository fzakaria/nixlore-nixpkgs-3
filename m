From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapyremote: 0.5.4 -> 0.5.5
Date: Sun, 27 Dec 2026 00:42:29 +0000
Message-ID: <607832.patch.dfbccc8737a8@nixpkgs.nixlore.dev>
In-Reply-To: <607832@nixpkgs.nixlore.dev>
References: <607832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607832/commits/dfbccc8737a84e769878a6554cfec33e7057b83b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyremote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/soapyremote/package.nix b/pkgs/by-name/so/soapyremote/package.nix
index a0f07f4eee4a..c2def8856558 100644
--- a/pkgs/by-name/so/soapyremote/package.nix
+++ b/pkgs/by-name/so/soapyremote/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapyremote";
-  version = "0.5.4";
+  version = "0.5.5";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyRemote";
     tag = "soapy-remote-${finalAttrs.version}";
-    hash = "sha256-ZXNxXqQeVkq2UMyk5Icy4K1LXxNvr7q+21203Q5K7sA=";
+    hash = "sha256-wsMHIjkrKq+1UmkLwraCZdh80Os12RcjAr9yaZ2Efcw=";
   };
 
   strictDeps = true;
