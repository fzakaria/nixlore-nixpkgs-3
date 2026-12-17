From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiolifx-effects: 0.3.2 -> 0.4.0
Date: Thu, 17 Dec 2026 20:03:29 +0000
Message-ID: <603907.patch.ec40a2e0287e@nixpkgs.nixlore.dev>
In-Reply-To: <603907@nixpkgs.nixlore.dev>
References: <603907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603907/commits/ec40a2e0287ef4a57cfb9b8ad550907cd9c19313
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiolifx-effects/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiolifx-effects/default.nix b/pkgs/development/python-modules/aiolifx-effects/default.nix
index ad3960957ae4..805b17fe2115 100644
--- a/pkgs/development/python-modules/aiolifx-effects/default.nix
+++ b/pkgs/development/python-modules/aiolifx-effects/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "aiolifx-effects";
-  version = "0.3.2";
+  version = "0.4.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit version;
     pname = "aiolifx_effects";
-    hash = "sha256-Mhxs5PNr2W9ych56WYUZTEGck4HVTQfkil3S3zHv6Qc=";
+    hash = "sha256-BVAy5knNcWWnTdQTCPBMn59rP5U6or1mrMj3uzvIRGI=";
   };
 
   propagatedBuildInputs = [ aiolifx ];
