From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openseachest: 26.03.2 -> 26.12.0
Date: Fri, 01 Jan 2027 02:20:37 +0000
Message-ID: <610026.patch.bc57f347c178@nixpkgs.nixlore.dev>
In-Reply-To: <610026@nixpkgs.nixlore.dev>
References: <610026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610026/commits/bc57f347c178e0baf9c843794f46d81f117f057b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openseachest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openseachest/package.nix b/pkgs/by-name/op/openseachest/package.nix
index 3bfb6a215571..a9e568959618 100644
--- a/pkgs/by-name/op/openseachest/package.nix
+++ b/pkgs/by-name/op/openseachest/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openseachest";
-  version = "26.03.2";
+  version = "26.12.0";
 
   src = fetchFromGitHub {
     owner = "Seagate";
     repo = "openSeaChest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wCuHiYlmZodJdyFJSTANL1TfUhENrSSQ72hMGo7VQrc=";
+    hash = "sha256-Ef3jSufnPW/iS/Xe6KPgzvBlcf3mF6/JOG4P3excthU=";
     fetchSubmodules = true;
   };
 
