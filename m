From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remarkable-mouse: 7.2.0 -> 7.5.0
Date: Mon, 21 Dec 2026 02:27:28 +0000
Message-ID: <605318.patch.41223e80058e@nixpkgs.nixlore.dev>
In-Reply-To: <605318@nixpkgs.nixlore.dev>
References: <605318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605318/commits/41223e80058e8d9c65150090831a31367acdcced
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remarkable-mouse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remarkable-mouse/package.nix b/pkgs/by-name/re/remarkable-mouse/package.nix
index c7164e76ab2d..e2fd007fa788 100644
--- a/pkgs/by-name/re/remarkable-mouse/package.nix
+++ b/pkgs/by-name/re/remarkable-mouse/package.nix
@@ -6,13 +6,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "remarkable-mouse";
-  version = "7.2.0";
+  version = "7.5.0";
 
   src = fetchFromGitHub {
     owner = "Evidlo";
     repo = "remarkable_mouse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/p+Vg5SzyIH2m0OWthKQ3xgV1KJlAlr1M0bdIi8O2Po=";
+    hash = "sha256-c03NaYaDsn/IK3nf8o1q/fOvxE3+6yv7vihZrmxqSCs=";
   };
 
   pyproject = true;
