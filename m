From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unsloth-zoo: 2026.11.12 -> 2026.12.7
Date: Sun, 06 Dec 2026 13:02:04 +0000
Message-ID: <598302.patch.025c3bb455b9@nixpkgs.nixlore.dev>
In-Reply-To: <598302@nixpkgs.nixlore.dev>
References: <598302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598302/commits/025c3bb455b91f5757bb642adefaa48dfe3619af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unsloth-zoo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
index db5c8fb7bef4..a99f259c62b5 100644
--- a/pkgs/development/python-modules/unsloth-zoo/default.nix
+++ b/pkgs/development/python-modules/unsloth-zoo/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "unsloth-zoo";
-  version = "2026.11.12";
+  version = "2026.12.7";
   pyproject = true;
 
   # no tags on GitHub
   src = fetchPypi {
     pname = "unsloth_zoo";
     inherit (finalAttrs) version;
-    hash = "sha256-GPDfzO9q/sQETMRA4orRPlvqOOhtX5Q3pxhUG4OMEDc=";
+    hash = "sha256-2bbXYNtENDKDDnQfZLJqJhZZ6xOC4fZvNdsvcVdQJv8=";
   };
 
   postPatch = ''
