From: "Kevin Deldycke" <kevin@deldycke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.extra-platforms: 14.0.1 -> 15.1.0
Date: Tue, 22 Dec 2026 17:28:57 +0000
Message-ID: <606043.patch.ef4b10ba2a95@nixpkgs.nixlore.dev>
In-Reply-To: <606043@nixpkgs.nixlore.dev>
References: <606043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606043/commits/ef4b10ba2a95e500e5374b7368bb3a87f7a046cd
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kdeldycke/extra-platforms/releases/tag/v15.1.0
---
 pkgs/development/python-modules/extra-platforms/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/extra-platforms/default.nix b/pkgs/development/python-modules/extra-platforms/default.nix
index e4d244042249..8d87cac2c90f 100644
--- a/pkgs/development/python-modules/extra-platforms/default.nix
+++ b/pkgs/development/python-modules/extra-platforms/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "extra-platforms";
-  version = "14.0.1";
+  version = "15.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kdeldycke";
     repo = "extra-platforms";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y8LFZtkhEdXk7Ueohb//WbSxswoR+L9aTxe0IeM5hn8=";
+    hash = "sha256-TQlMvuLaxW6qPkt9PXq1nAklhGUtXxTxXiaL+hLKthQ=";
   };
 
   build-system = [ uv-build ];
