From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-speed-cli: 1.0.12 -> 1.0.13
Date: Fri, 25 Dec 2026 00:01:47 +0000
Message-ID: <607088.patch.03719acc3214@nixpkgs.nixlore.dev>
In-Reply-To: <607088@nixpkgs.nixlore.dev>
References: <607088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607088/commits/03719acc3214a0ea41ea636627bffbdb2d647c20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225000147.igmbkkneUJgySxoSFv4k6SiEALzUNbUNsrZz2FvlFu4@z>

---
 pkgs/by-name/cl/cloudflare-speed-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflare-speed-cli/package.nix b/pkgs/by-name/cl/cloudflare-speed-cli/package.nix
index fe067541734b..77a0efda9487 100644
--- a/pkgs/by-name/cl/cloudflare-speed-cli/package.nix
+++ b/pkgs/by-name/cl/cloudflare-speed-cli/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cloudflare-speed-cli";
-  version = "1.0.12";
+  version = "1.0.13";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kavehtehrani";
     repo = "cloudflare-speed-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xZsAwUED3xvhme0KSJAFFUGth081c85S36x3jsnebS4=";
+    hash = "sha256-STsZ2Ewm0zHDue2Lp7SGpoR1zWOvB4zUaK1m9U+LEjY=";
   };
 
-  cargoHash = "sha256-QrYrKXh5hZYDC5IGho/xEgeXT2W2ohUXcP0qjZIsIs0=";
+  cargoHash = "sha256-NJOuIBeAjQw66hEFIaYTuKTmWmEDbimpB/glueatc9I=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
