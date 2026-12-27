From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioshelly: 14.8.1 -> 14.9.0
Date: Sun, 27 Dec 2026 21:28:36 +0000
Message-ID: <608228.patch.3ba61595737a@nixpkgs.nixlore.dev>
In-Reply-To: <608228@nixpkgs.nixlore.dev>
References: <608228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608228/commits/3ba61595737a2d115872abf5f6cce9badc5229d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioshelly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioshelly/default.nix b/pkgs/development/python-modules/aioshelly/default.nix
index d6e0fda781e9..0156daf52c9c 100644
--- a/pkgs/development/python-modules/aioshelly/default.nix
+++ b/pkgs/development/python-modules/aioshelly/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioshelly";
-  version = "14.8.1";
+  version = "14.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aioshelly";
     tag = finalAttrs.version;
-    hash = "sha256-sGnc0NtyUAA1xyxaoolIDv1Io7AxvXV70IpIvNTP6WU=";
+    hash = "sha256-nVhgcQOk69SHiavJuevUp/DUGbyQhZBgPX74lzgp1iI=";
   };
 
   build-system = [ setuptools ];
