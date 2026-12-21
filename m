From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proftpd: 1.3.9f -> 1.3.9g
Date: Mon, 21 Dec 2026 10:39:14 +0000
Message-ID: <605427.patch.d4b2d3dac514@nixpkgs.nixlore.dev>
In-Reply-To: <605427@nixpkgs.nixlore.dev>
References: <605427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605427/commits/d4b2d3dac5142e5180fb4054a784015922992328
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proftpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proftpd/package.nix b/pkgs/by-name/pr/proftpd/package.nix
index eeb97b00867a..ac7b9ad36c67 100644
--- a/pkgs/by-name/pr/proftpd/package.nix
+++ b/pkgs/by-name/pr/proftpd/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "proftpd";
-  version = "1.3.9f";
+  version = "1.3.9g";
 
   src = fetchFromGitHub {
     owner = "proftpd";
     repo = "proftpd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fTGkoq+jdzXkg+BNSGcnfg/5j3ULaQsxMuq91H+fNtA=";
+    hash = "sha256-hISOK94gX8Ln67kTIFx4818Zb8dYRkDq3YDzqtnx6Vo=";
   };
 
   patches = [ ./no-install-user.patch ];
