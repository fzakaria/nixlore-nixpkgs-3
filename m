From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-lts: 7.0.2-unstable-2026-11-27 -> 7.0.2-unstable-2026-12-18
Date: Fri, 18 Dec 2026 19:37:32 +0000
Message-ID: <604365.patch.7d1359b94322@nixpkgs.nixlore.dev>
In-Reply-To: <604365@nixpkgs.nixlore.dev>
References: <604365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604365/commits/7d1359b94322f23405962d219da765637e840794
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f814c4cee71d7eab11524c1030b6606126a24f12)
---
 pkgs/by-name/in/incus/lts.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/incus/lts.nix b/pkgs/by-name/in/incus/lts.nix
index 866768ab0b5a..134f841cdbd7 100644
--- a/pkgs/by-name/in/incus/lts.nix
+++ b/pkgs/by-name/in/incus/lts.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  hash = "sha256-sq2Ed07yPlOuO7l29v7T6zb1ZVeBfbA6z14+jxQ7K4E=";
-  version = "7.0.2-unstable-2026-11-27";
-  vendorHash = "sha256-n4b6XAmkrO4Mgd05cr1apcRCC1eKeRsZTX0AKvWcX8Q=";
-  rev = "11c8e7c9620c1e282d87e0e26ea04a20dd06fa46";
+  hash = "sha256-yS2dsZr4MUJDE1/sW5e2WVdxDu55mwvFwMSTFZ7HBXM=";
+  version = "7.0.2-unstable-2026-12-18";
+  vendorHash = "sha256-heDfTOP0j3jXpwwwPSSrunf/OGugnco/QsTKyx4clkI=";
+  rev = "def23172ae126a525550ced91c16c798d16e72ce";
   lts = true;
   nixUpdateExtraArgs = [
     "--version-regex=^v(7\\.0\\.[0-9]+)$"
