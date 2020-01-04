From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flexget: add marsam to maintainers
Date: Sat, 04 Jan 2020 22:50:52 +0000
Message-ID: <76956.patch.0f9eda896b3d@nixpkgs.nixlore.dev>
In-Reply-To: <76956@nixpkgs.nixlore.dev>
References: <76956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76956/commits/0f9eda896b3d3b9ce29a862f803010e6d6048cba
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/flexget/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
index af80ac48abee..98d37fae9114 100644
--- a/pkgs/applications/networking/flexget/default.nix
+++ b/pkgs/applications/networking/flexget/default.nix
@@ -1,9 +1,5 @@
 { lib, python3Packages }:
 
-# Flexget have been a trouble maker in the past,
-# if you see flexget breaking when updating packages, don't worry.
-# The current state is that we have no active maintainers for this package.
-# -- Mic92
 python3Packages.buildPythonApplication rec {
   pname = "FlexGet";
   version = "3.0.31";
@@ -61,6 +57,6 @@ python3Packages.buildPythonApplication rec {
     homepage    = "https://flexget.com/";
     description = "Multipurpose automation tool for all of your media";
     license     = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ marsam ];
   };
 }
