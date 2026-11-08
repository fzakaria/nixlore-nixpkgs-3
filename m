From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toolhive: 0.56.0 -> 0.81.0
Date: Sun, 08 Nov 2026 13:10:00 +0000
Message-ID: <584941.patch.a709c2b3d97a@nixpkgs.nixlore.dev>
In-Reply-To: <584941@nixpkgs.nixlore.dev>
References: <584941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584941/commits/a709c2b3d97a9efa8793c65a619648e32a06f419
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toolhive/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/toolhive/package.nix b/pkgs/by-name/to/toolhive/package.nix
index c44b75f73151..90658f1f1b1a 100644
--- a/pkgs/by-name/to/toolhive/package.nix
+++ b/pkgs/by-name/to/toolhive/package.nix
@@ -8,16 +8,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "toolhive";
-  version = "0.56.0";
+  version = "0.81.0";
 
   src = fetchFromGitHub {
     owner = "stacklok";
     repo = "toolhive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rssF9ODeL/ISfJSqzD40RhOz1AeX+gMs+ruf5XRT6iM=";
+    hash = "sha256-Meke59G81dMKh7mNCJZ9iCwsu5MaLDKz7+RiCBTDAuI=";
   };
 
-  vendorHash = "sha256-37Eq3KDt6pMFTLL2MgkD0F1WvEGUhtA8fTOuxPVcgyA=";
+  vendorHash = "sha256-um9N4+XfIkX13+D0KkmlNAH2bAwgmcVbyU2SKZ5JQG4=";
 
   ldflags = [
     "-s"
