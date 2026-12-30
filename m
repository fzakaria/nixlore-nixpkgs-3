From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapyuhd: 0.4.2 -> 0.4.3
Date: Wed, 30 Dec 2026 02:34:39 +0000
Message-ID: <609248.patch.ac7f90e6788c@nixpkgs.nixlore.dev>
In-Reply-To: <609248@nixpkgs.nixlore.dev>
References: <609248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609248/commits/ac7f90e6788c4fda53e7a052315ec11ccda103a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyuhd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/soapyuhd/package.nix b/pkgs/by-name/so/soapyuhd/package.nix
index a9af9b3a7ad6..2e18f15fb961 100644
--- a/pkgs/by-name/so/soapyuhd/package.nix
+++ b/pkgs/by-name/so/soapyuhd/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapyuhd";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyUHD";
     tag = "soapy-uhd-${finalAttrs.version}";
-    hash = "sha256-keIZysr40LAscSKyfbSFQ4+t9oiPjwS4RbXr8Mgb2cc=";
+    hash = "sha256-VrcFFljUquFEbOYcpwnOdAYBfiMMjzj6+A5zHEv90r4=";
   };
 
   strictDeps = true;
