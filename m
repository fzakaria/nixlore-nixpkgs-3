From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tesla-fleet-api: 1.25.0 -> 1.28.0
Date: Thu, 24 Dec 2026 10:11:45 +0000
Message-ID: <606838.patch.f971a7b3d148@nixpkgs.nixlore.dev>
In-Reply-To: <606838@nixpkgs.nixlore.dev>
References: <606838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606838/commits/f971a7b3d148808d2b7f0133e0636e42fa6fe6a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tesla-fleet-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tesla-fleet-api/default.nix b/pkgs/development/python-modules/tesla-fleet-api/default.nix
index 279ed9b36c29..058dc127340f 100644
--- a/pkgs/development/python-modules/tesla-fleet-api/default.nix
+++ b/pkgs/development/python-modules/tesla-fleet-api/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tesla-fleet-api";
-  version = "1.25.0";
+  version = "1.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "python-tesla-fleet-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9N4t+tKArhLyWEKcE1q3KjF3EUweqp9dQ3+foeJNmBE=";
+    hash = "sha256-6IswbAKZfHVpqNG0mWMQWMyP7CXvFwr3CRFYpXFPgaY=";
   };
 
   build-system = [ setuptools ];
