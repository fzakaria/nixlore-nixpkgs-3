From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] go-passbolt-cli: 0.5.3 -> 0.5.4
Date: Thu, 31 Dec 2026 19:50:50 +0000
Message-ID: <609932.patch.e86ee1250b5d@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/e86ee1250b5d3c9aa79bf24ebb6352ebac5eaab5
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-passbolt-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-passbolt-cli/package.nix b/pkgs/by-name/go/go-passbolt-cli/package.nix
index 7309d04bc5b3..f997db618ad1 100644
--- a/pkgs/by-name/go/go-passbolt-cli/package.nix
+++ b/pkgs/by-name/go/go-passbolt-cli/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-passbolt-cli";
-  version = "0.5.3";
+  version = "0.5.4";
 
   src = fetchFromGitHub {
     owner = "passbolt";
     repo = "go-passbolt-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jyD1qt17INgcOMSF59pOpC2CC0NH1Y1pDUcgsebZcXk=";
+    hash = "sha256-34Z76k/ootk8e4gmfzAiUJ4E3KtnU3efEUNIiGZxcf4=";
   };
 
-  vendorHash = "sha256-7/ANck8wqTYCm9lCiA3vQ/0xLIZn4ivVjSIK6msxhkg=";
+  vendorHash = "sha256-kpzu4+bSsf1nKPu/XBqjvKuPXBjoimxJuu42OmC9Q94=";
 
   ldflags = [
     "-X=main.version=${finalAttrs.version}"
