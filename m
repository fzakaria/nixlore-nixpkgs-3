From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.extra-platforms: 14.0.1 -> 15.1.0
Date: Tue, 22 Dec 2026 12:48:32 +0000
Message-ID: <605972.patch.728d1ee45877@nixpkgs.nixlore.dev>
In-Reply-To: <605972@nixpkgs.nixlore.dev>
References: <605972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605972/commits/728d1ee45877e298c3663a48a8a46f3d00a9a2d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
