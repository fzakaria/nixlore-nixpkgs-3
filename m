From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.soco: 0.32.5 -> 0.33.4
Date: Wed, 25 Nov 2026 06:53:48 +0000
Message-ID: <592862.patch.8de88423de9a@nixpkgs.nixlore.dev>
In-Reply-To: <592862@nixpkgs.nixlore.dev>
References: <592862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592862/commits/8de88423de9ae50f6bc3c9507df6ec62efa1a7d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/soco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
index d8ea3afac6d2..79c5d8734c7e 100644
--- a/pkgs/development/python-modules/soco/default.nix
+++ b/pkgs/development/python-modules/soco/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "soco";
-  version = "0.32.5";
+  version = "0.33.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SoCo";
     repo = "SoCo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PPJ+//Olr2ZCtH6L6sCqCw5qCKtmkbYm3K7gJuSTHlg=";
+    hash = "sha256-Ady3uErnZcQNoeuDRlOMZ4HjEHkcmseTPhjAvAFva0w=";
   };
 
   postPatch = ''
