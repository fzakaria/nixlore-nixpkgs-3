From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bumps: 1.0.5 -> 1.1.0
Date: Mon, 21 Dec 2026 10:35:54 +0000
Message-ID: <605424.patch.42d4910e13e3@nixpkgs.nixlore.dev>
In-Reply-To: <605424@nixpkgs.nixlore.dev>
References: <605424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605424/commits/42d4910e13e328267d5edf40e6dbf0f6963b66ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bumps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bumps/default.nix b/pkgs/development/python-modules/bumps/default.nix
index d4444f32b14e..32ff6d1cf645 100644
--- a/pkgs/development/python-modules/bumps/default.nix
+++ b/pkgs/development/python-modules/bumps/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bumps";
-  version = "1.0.5";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bumps";
     repo = "bumps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s+SZRH53R5itCUww+lCxk7iEm4tgZcGkvIDyI12fKcY=";
+    hash = "sha256-AsQss+hPbAuF8KyMMSuGf9xHAZbTcefLKSIgm41S4lA=";
   };
 
   postPatch = ''
