From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] urdfdom-headers: 3.0.0 -> 3.0.1
Date: Thu, 17 Dec 2026 21:22:31 +0000
Message-ID: <603937.patch.23713add6f96@nixpkgs.nixlore.dev>
In-Reply-To: <603937@nixpkgs.nixlore.dev>
References: <603937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603937/commits/23713add6f961cf756ce1e3d95eab427d70547ad
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ros/urdfdom_headers/compare/3.0.0...3.0.1
---
 pkgs/by-name/ur/urdfdom-headers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ur/urdfdom-headers/package.nix b/pkgs/by-name/ur/urdfdom-headers/package.nix
index 48965207c181..dd7093239f63 100644
--- a/pkgs/by-name/ur/urdfdom-headers/package.nix
+++ b/pkgs/by-name/ur/urdfdom-headers/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "urdfdom-headers";
-  version = "3.0.0";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "ros";
     repo = "urdfdom_headers";
     tag = finalAttrs.version;
-    hash = "sha256-9bKUuHKSzYiKNDbZwMkB9rbeDC1CUv4X8wDBKkuJkp8=";
+    hash = "sha256-02tzejgWhcN74ybqq3tJno/xXJkyOQjnGkdSS2ncxVs=";
   };
 
   patches = [
