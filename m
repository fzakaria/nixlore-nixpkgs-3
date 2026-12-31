From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lstk: 2.1.3 -> 2.1.5
Date: Thu, 31 Dec 2026 18:16:02 +0000
Message-ID: <609914.patch.1a500203d48f@nixpkgs.nixlore.dev>
In-Reply-To: <609914@nixpkgs.nixlore.dev>
References: <609914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609914/commits/1a500203d48f22406cb6ded45d743603431895fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lstk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ls/lstk/package.nix b/pkgs/by-name/ls/lstk/package.nix
index ecf974d6a0b5..0c833033887e 100644
--- a/pkgs/by-name/ls/lstk/package.nix
+++ b/pkgs/by-name/ls/lstk/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lstk";
-  version = "2.1.3";
+  version = "2.1.5";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     owner = "localstack";
     repo = "lstk";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-pfEwYhanVT3msIXd6gC34KDIJmr5sdGF1jUfigIF+AA=";
+    sha256 = "sha256-zR61k72A4jnwz5JGw6UhRABke3QzA/kTvvXHeqZSpmQ=";
   };
 
-  vendorHash = "sha256-fh5/OYrZwbpxlJPXiIL8Qyq9jQm+wWFwJr0tuWDEMiE=";
+  vendorHash = "sha256-Iv2XIsglLF1TX1bKddI+oJ/x1I0q2AuPkii+HIUS+M0=";
 
   excludedPackages = "test/integration";
 
