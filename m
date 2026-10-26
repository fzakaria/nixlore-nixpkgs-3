From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcxtools: 7.1.2 -> 8.1.1
Date: Mon, 26 Oct 2026 02:13:24 +0000
Message-ID: <579049.patch.e2c5de0c129c@nixpkgs.nixlore.dev>
In-Reply-To: <579049@nixpkgs.nixlore.dev>
References: <579049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579049/commits/e2c5de0c129c49d4a4f337a67d786fe738af181a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcxtools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hc/hcxtools/package.nix b/pkgs/by-name/hc/hcxtools/package.nix
index 3770152566b3..a03dbf8ba266 100644
--- a/pkgs/by-name/hc/hcxtools/package.nix
+++ b/pkgs/by-name/hc/hcxtools/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hcxtools";
-  version = "7.1.2";
+  version = "8.1.1";
 
   src = fetchFromGitHub {
     owner = "ZerBea";
     repo = "hcxtools";
     tag = finalAttrs.version;
-    hash = "sha256-v33RpDKA4OeUU4YXXWhHpdlqQvxk4HIWQKCPskdTSTU=";
+    hash = "sha256-uCnPleNP/5SpM8pKvIFrXzMHenJa03JcZeQgNlDki7E=";
   };
 
   nativeBuildInputs = [ pkg-config ];
