From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmbootstrap: 3.13.0 -> 3.13.1
Date: Mon, 28 Dec 2026 07:08:49 +0000
Message-ID: <608370.patch.6b193c45fe5e@nixpkgs.nixlore.dev>
In-Reply-To: <608370@nixpkgs.nixlore.dev>
References: <608370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608370/commits/6b193c45fe5e95adea2ef4e9e40a09bb018da40f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmbootstrap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
index 7fde48cfd774..2023e05e6b9f 100644
--- a/pkgs/by-name/pm/pmbootstrap/package.nix
+++ b/pkgs/by-name/pm/pmbootstrap/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pmbootstrap";
-  version = "3.13.0";
+  version = "3.13.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "nura";
     repo = "pmbootstrap";
     tag = version;
-    hash = "sha256-lo5M3clpgWVIraB5MPEPLkv7UMBeu+QZm40zP+mq3a4=";
+    hash = "sha256-yCP+X1j0U6hI+eoTII5QQXWR8B7KLmBMMB/W35ajfh4=";
     domain = "gitlab.nura.eco";
   };
 
