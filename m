From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rush-lyrics: 7.5.5 -> 7.5.6
Date: Thu, 24 Dec 2026 10:30:33 +0000
Message-ID: <606843.patch.f5368bd7a04c@nixpkgs.nixlore.dev>
In-Reply-To: <606843@nixpkgs.nixlore.dev>
References: <606843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606843/commits/f5368bd7a04cfbc5aba2450d37ee934e343e2be9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb33445912284e182f3079b12e543ed4ed95400b)
---
 pkgs/by-name/ru/rush-lyrics/deps.json   | 18 +++++++++---------
 pkgs/by-name/ru/rush-lyrics/package.nix |  4 ++--
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ru/rush-lyrics/deps.json b/pkgs/by-name/ru/rush-lyrics/deps.json
index 2447d6188eaf..895dc01b3263 100644
--- a/pkgs/by-name/ru/rush-lyrics/deps.json
+++ b/pkgs/by-name/ru/rush-lyrics/deps.json
@@ -2056,15 +2056,15 @@
    "jar": "sha256-m6e1pVcxky8q7JThOLDxUWYVjliBSX37VV2zCDa31gc=",
    "pom": "sha256-AcQzRdHxDNt/hLVN8IpdurohBLThkh0bM0uN243i6Io="
   },
-  "net/engawapg/lib#zoomable-desktop/2.16.0": {
-   "jar": "sha256-Jo5gi24ftmzWEYHCvpV1l7SOhALw0v9vixDURldOyYw=",
-   "module": "sha256-DGPM4LLF2T3GaNkgn/MBgOzabStHSr+/ts/DptjdB7A=",
-   "pom": "sha256-i7GPE2UabCNGe03SiQk1QpkuPUvIp7CvJ6kyB7Y5alQ="
-  },
-  "net/engawapg/lib#zoomable/2.16.0": {
-   "jar": "sha256-LcRA9S8SxdChy3y33IJ6p79EYpcZOhQpXT0ciX2emaQ=",
-   "module": "sha256-rmFEiTz9tDYhKp0bAtDmaGwIye7VtahRdgYqTsgoYzk=",
-   "pom": "sha256-qBerkMvDMrEWAFnuZKhp+XrSGbc3Gal1sau6PdnheIU="
+  "net/engawapg/lib#zoomable-desktop/2.17.0": {
+   "jar": "sha256-9DEkODqA3/C8KYoT5bI72v5ITeLyNybC4wsfOmPa0RE=",
+   "module": "sha256-cqKtRZBZrQkjAxWKy7snIzwIjiO4GxoEvn+mHb5WJok=",
+   "pom": "sha256-tcbK9yki2dlwHrx2YX7ymTz/JUYCMBAydi6SNxEyTJY="
+  },
+  "net/engawapg/lib#zoomable/2.17.0": {
+   "jar": "sha256-XuJeaUMKne1TDapuqLAorWbp4amDHgfgrmwxLsjC0Ao=",
+   "module": "sha256-lelbJruX2ZHn2RkXUSLOc9GbDY2AKwG4p6F3gNY9tYc=",
+   "pom": "sha256-Bxp6aXrMSy8f+dB35HEUc7Zb2xSphi+vCwkt/QK88vk="
   },
   "net/java/dev/jna#jna-platform/5.13.0": {
    "jar": "sha256-R017iPbpcAm27B2YwwJN2VwjGHxl2r+8NTMbysPRc90=",
diff --git a/pkgs/by-name/ru/rush-lyrics/package.nix b/pkgs/by-name/ru/rush-lyrics/package.nix
index c755a311f8d6..e181f33f9bf7 100644
--- a/pkgs/by-name/ru/rush-lyrics/package.nix
+++ b/pkgs/by-name/ru/rush-lyrics/package.nix
@@ -35,13 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "rush-lyrics";
-  version = "7.5.5";
+  version = "7.5.6";
 
   src = fetchFromGitHub {
     owner = "shub39";
     repo = "Rush";
     tag = finalAttrs.version;
-    hash = "sha256-d2pTwZ+S5uQt4DUBmqf3n/9DkGs/jnGhfYlhcgHX74w=";
+    hash = "sha256-xoizgbJuJl/uGKSQKmTqdbYDkj6N5a5NxbAMZF61JNE=";
   };
 
   patches = [
