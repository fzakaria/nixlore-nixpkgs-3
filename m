From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garm-reconcile: 0.1.0 -> 0.2.0
Date: Tue, 22 Dec 2026 22:50:02 +0000
Message-ID: <606185.patch.804c6fa54bf4@nixpkgs.nixlore.dev>
In-Reply-To: <606185@nixpkgs.nixlore.dev>
References: <606185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606185/commits/804c6fa54bf496ab8b0cdcfeffba13f74e745c99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garm-reconcile/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/garm-reconcile/package.nix b/pkgs/by-name/ga/garm-reconcile/package.nix
index 84a89413ff09..58fd1abffa1c 100644
--- a/pkgs/by-name/ga/garm-reconcile/package.nix
+++ b/pkgs/by-name/ga/garm-reconcile/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "garm-reconcile";
-  version = "0.1.0";
+  version = "0.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "katexochen";
     repo = "garm-reconcile";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l9qrfIZvLsNENJNAAYy7iUcdHtwsGDNyPAqL2qzg/Ng=";
+    hash = "sha256-LM4RqidfZRKm+VljrDQZNLAbxt45EkDc2r4B/x3DJIQ=";
   };
 
-  vendorHash = "sha256-BSVasuE8ugpdKkNoLoQ+f0dtTBon0IKtRIp9Ua0Geto=";
+  vendorHash = "sha256-SY6weuvUMpeu00vs0yDFnh+RiP9Ob2/yr+VbTf1iFk0=";
 
   ldflags = [ "-s" ];
 
