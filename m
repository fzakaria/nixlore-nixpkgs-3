From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satochip-utils: 0.4.2 -> 0.4.3
Date: Tue, 22 Dec 2026 07:01:35 +0000
Message-ID: <605878.patch.8b7bcf2f8093@nixpkgs.nixlore.dev>
In-Reply-To: <605878@nixpkgs.nixlore.dev>
References: <605878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605878/commits/8b7bcf2f8093546b2099d8b0ea4b8948aa9ad2a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satochip-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
index b8bd8515e52b..c5fdc64a5efb 100644
--- a/pkgs/by-name/sa/satochip-utils/package.nix
+++ b/pkgs/by-name/sa/satochip-utils/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "satochip-utils";
-  version = "0.4.2";
+  version = "0.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Toporin";
     repo = "Satochip-Utils";
     tag = "v${version}";
-    hash = "sha256-w/ZdP5EZngD2TenGTzYLKK6zuvNfI89AoPYLFOYpza8=";
+    hash = "sha256-Noh3qCpgfb5SNFW6g0HTISm0ENnfW3ybr39D96KGBB8=";
   };
 
   build-system = [ python3Packages.setuptools ];
