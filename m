From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odfdo: 3.27.3 -> 3.28.1
Date: Sat, 28 Nov 2026 20:05:22 +0000
Message-ID: <594693.patch.53801a2bc490@nixpkgs.nixlore.dev>
In-Reply-To: <594693@nixpkgs.nixlore.dev>
References: <594693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594693/commits/53801a2bc49057f81ed8aae2ee8c3c58032fd014
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odfdo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/odfdo/default.nix b/pkgs/development/python-modules/odfdo/default.nix
index feb2d1c69d90..aaccdf11f18a 100644
--- a/pkgs/development/python-modules/odfdo/default.nix
+++ b/pkgs/development/python-modules/odfdo/default.nix
@@ -10,14 +10,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "odfdo";
-  version = "3.27.3";
+  version = "3.28.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdum";
     repo = "odfdo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iqxDbsmuIhM1cwhM36irCPWAPCc4rf0CDFg0A6JlCwQ=";
+    hash = "sha256-2C9xpm96SRHnBDPm41JBeB381pZ0vSmtJxwkgYEz2og=";
   };
 
   build-system = [ uv-build ];
