From: "Adib Hanna" <adibhanna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes-desktop: 2.102.1 -> 2.105.0
Date: Tue, 29 Dec 2026 17:13:32 +0000
Message-ID: <609021.patch.c7914fc5649e@nixpkgs.nixlore.dev>
In-Reply-To: <609021@nixpkgs.nixlore.dev>
References: <609021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609021/commits/c7914fc5649ec768759fcfbb4442b89810d7a99e
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index 67be9f34a0b4..eba8267eba02 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.102.1";
-  npmDepsHash = "sha256-HeIxZVePBguYtUlsTep7Lqzv0XBtDKdFlzygfc9KLao=";
+  version = "2.105.0";
+  npmDepsHash = "sha256-p5YWvXnyABgf1leRYttECDZND/9APmyhdQnYvuCZe1g=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hN8yE6IWsnVClVRmsRKITJFf/SgQglOStqjOd5MYtIc=";
+    hash = "sha256-BVl0QpVu41Z1oHCcOWsHSqthiRTppi5HaSeRg6knWHs=";
   };
 
   npmWorkspace = "apps/desktop";
