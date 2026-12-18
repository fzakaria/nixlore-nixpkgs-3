From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcld: 0.55.0 -> 0.56.0
Date: Fri, 18 Dec 2026 05:37:06 +0000
Message-ID: <604071.patch.9fe05f55eaa7@nixpkgs.nixlore.dev>
In-Reply-To: <604071@nixpkgs.nixlore.dev>
References: <604071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604071/commits/9fe05f55eaa76e161cac2692e3b977ceaaa21de6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcld/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
index 79591cfc452d..1835af38f7d4 100644
--- a/pkgs/by-name/tc/tcld/package.nix
+++ b/pkgs/by-name/tc/tcld/package.nix
@@ -10,12 +10,12 @@
 
 buildGoModule (finalAttrs: {
   pname = "tcld";
-  version = "0.55.0";
+  version = "0.56.0";
   src = fetchFromGitHub {
     owner = "temporalio";
     repo = "tcld";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VbhjfcGSXMJr/oaSDA7s8EuJhmyCdFfyix4T0bTfNE0=";
+    hash = "sha256-N2VneoRDmpX52hfhsTUYAx60IaJThUIXFvSgJP0h6qc=";
     # Populate values from the git repository; by doing this in 'postFetch' we
     # can delete '.git' afterwards and the 'src' should stay reproducible.
     leaveDotGit = true;
