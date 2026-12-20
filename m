From: "comonad" <comonad@a-stable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openfreebuds: 0.18.1 -> 0.19.0
Date: Sun, 20 Dec 2026 17:22:00 +0000
Message-ID: <605133.patch.f6bb598b272e@nixpkgs.nixlore.dev>
In-Reply-To: <605133@nixpkgs.nixlore.dev>
References: <605133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605133/commits/f6bb598b272e0df6e072ae540bddb99740697d93
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfreebuds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openfreebuds/package.nix b/pkgs/by-name/op/openfreebuds/package.nix
index ad132125e625..f0acd45b0c48 100644
--- a/pkgs/by-name/op/openfreebuds/package.nix
+++ b/pkgs/by-name/op/openfreebuds/package.nix
@@ -8,13 +8,13 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "openfreebuds";
-  version = "0.18.1";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "melianmiko";
     repo = "OpenFreebuds";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OSFYe3IZXyVy+bJZbGmmDIrLS0EtdsHrJkvgMoEPYNE=";
+    hash = "sha256-+Kw4Mfvvb8cXL92CrmX2RiSLSR9ByleTb3uIxvBn8zw=";
   };
 
   pyproject = true;
