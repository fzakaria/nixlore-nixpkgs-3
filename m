From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] contact: 1.7.4 -> 1.7.5
Date: Sun, 20 Dec 2026 13:37:35 +0000
Message-ID: <605064.patch.89a624506bd3@nixpkgs.nixlore.dev>
In-Reply-To: <605064@nixpkgs.nixlore.dev>
References: <605064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605064/commits/89a624506bd3228c868613fa618c3eade8632e93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/contact/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/contact/package.nix b/pkgs/by-name/co/contact/package.nix
index 558e93b182a6..53d7c405a17b 100644
--- a/pkgs/by-name/co/contact/package.nix
+++ b/pkgs/by-name/co/contact/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "contact";
-  version = "1.7.4";
+  version = "1.7.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdxlocations";
     repo = "contact";
     tag = finalAttrs.version;
-    hash = "sha256-cN5sovLjmU06Z0TBXjDPgZ7EIqMCOBLTkaV++L0/mfU=";
+    hash = "sha256-cIEvVAbrwcivsvWsZEwEPuHh6VzyGbkIE+wT+fzctD8=";
   };
 
   dependencies = [ python3Packages.meshtastic ];
