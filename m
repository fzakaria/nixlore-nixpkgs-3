From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3altlayout: 0.3 -> 1.1.5
Date: Fri, 19 Jan 2024 05:05:19 +0000
Message-ID: <281959.patch.95dae52b625b@nixpkgs.nixlore.dev>
In-Reply-To: <281959@nixpkgs.nixlore.dev>
References: <281959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281959/commits/95dae52b625b086535c74fbd48b39303f37d0090
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3altlayout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/i3/i3altlayout/package.nix b/pkgs/by-name/i3/i3altlayout/package.nix
index 752b3a6bd9f1..31abdbf9bf64 100644
--- a/pkgs/by-name/i3/i3altlayout/package.nix
+++ b/pkgs/by-name/i3/i3altlayout/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "i3altlayout";
-  version = "0.3";
+  version = "1.1.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-DhOYeSCxKthr2fEMGMBXjUYeCJjj6AV4d05So4eDF8A=";
+    hash = "sha256-LB5EdVaTB2Z6L6z9REk6QTL22qlKDPoa+OEWksUs8gc=";
   };
 
   build-system = with python3Packages; [
