From: "Tom Saeger" <tom.saeger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.dotfiles: 0.6.3 -> 0.6.4
Date: Thu, 07 Sep 2017 04:18:38 +0000
Message-ID: <29066.patch.cf91f917ec7e@nixpkgs.nixlore.dev>
In-Reply-To: <29066@nixpkgs.nixlore.dev>
References: <29066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29066/commits/cf91f917ec7e221abdfa5409afd4b5009cf17274
X-GitHub-Login: tsaeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aebb8e2be771..4cd47ade12da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5120,11 +5120,11 @@ in {
   };
 
   dotfiles = buildPythonPackage rec {
-    name = "dotfiles-0.6.3";
+    name = "dotfiles-0.6.4";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/d/dotfiles/${name}.tar.gz";
-      sha256 = "45ecfd7f2ed9d0f2a7ac632c9bd0ebdca758d8bbc2b6f11562579d525f0467b8";
+      sha256 = "03qis6m9r2qh00sqbgwsm883s4bj1ibwpgk86yh4l235mdw8jywv";
     };
 
     doCheck = true;
