From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.ghostel: 0.69.0 -> 0.70.0
Date: Thu, 31 Dec 2026 02:28:49 +0000
Message-ID: <609684.patch.cc0aeb405938@nixpkgs.nixlore.dev>
In-Reply-To: <609684@nixpkgs.nixlore.dev>
References: <609684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609684/commits/cc0aeb4059386d71a3f0f54b38a170db4803b851
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/ghostel/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
index a768a9e4bfab..cc1e93fcc82b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
@@ -58,13 +58,13 @@ in
 melpaBuild (finalAttrs: {
   pname = "ghostel";
 
-  version = "0.69.0";
+  version = "0.70.0";
 
   src = fetchFromGitHub {
     owner = "dakra";
     repo = "ghostel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Oy90tuKq/fXk5trOPtlAjbTuSxftKiNlgGam4f3zvAY=";
+    hash = "sha256-c8Vj62us6tbxHRsj/WwUQmxZBZ+50yBMH38ntmL+BEY=";
   };
 
   # these can be put into mkModule, but we put them here to ease user overrideAttrs
