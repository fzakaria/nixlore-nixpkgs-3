From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamlit: 1.67.0 -> 1.69.0
Date: Thu, 03 Dec 2026 03:44:10 +0000
Message-ID: <596905.patch.602384dcf1b1@nixpkgs.nixlore.dev>
In-Reply-To: <596905@nixpkgs.nixlore.dev>
References: <596905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596905/commits/602384dcf1b1d62bc779a5c8e27a5434c2d8e2da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/streamlit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/streamlit/default.nix b/pkgs/development/python-modules/streamlit/default.nix
index c6e8bec7c1e2..fa40769fda13 100644
--- a/pkgs/development/python-modules/streamlit/default.nix
+++ b/pkgs/development/python-modules/streamlit/default.nix
@@ -34,12 +34,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "streamlit";
-  version = "1.67.0";
+  version = "1.69.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-WBWdrhGZISJQv6X7ugdAmWEpADJmwsN9RlFR73bEjzs=";
+    hash = "sha256-wusbu76aSop7B+iu5GA9KJPVqf9ld4wDbo4SD40T4kU=";
   };
 
   build-system = [ setuptools ];
