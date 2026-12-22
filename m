From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goawk: 1.33.0 -> 1.34.0
Date: Tue, 22 Dec 2026 23:07:53 +0000
Message-ID: <606193.patch.2715dc0f42c9@nixpkgs.nixlore.dev>
In-Reply-To: <606193@nixpkgs.nixlore.dev>
References: <606193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606193/commits/2715dc0f42c99f3085fd9c68ab5e4535942361a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goawk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goawk/package.nix b/pkgs/by-name/go/goawk/package.nix
index 7f4f2af3e380..f67166721203 100644
--- a/pkgs/by-name/go/goawk/package.nix
+++ b/pkgs/by-name/go/goawk/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "goawk";
-  version = "1.33.0";
+  version = "1.34.0";
 
   src = fetchFromGitHub {
     owner = "benhoyt";
     repo = "goawk";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3vBijQE2ZxJyUYnbmk0h/qn0NVN0+p5QUj9KreLrIq8=";
+    hash = "sha256-jlC4n3XvoQ1H39SL+xADeH0x3r99lcXaX29AA9xlp88=";
   };
 
   vendorHash = null;
