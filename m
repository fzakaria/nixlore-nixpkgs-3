From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audit: 4.2.1 -> 4.2.2
Date: Thu, 24 Dec 2026 13:52:51 +0000
Message-ID: <606926.patch.acde1655699a@nixpkgs.nixlore.dev>
In-Reply-To: <606926@nixpkgs.nixlore.dev>
References: <606926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606926/commits/acde1655699a1d49ef6cb6609eecb02bd0bdafa7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c02bd0ed36a3e2af368247db0b277f22c26ae118)
---
 pkgs/by-name/au/audit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index 722eb7039611..09732aaef237 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -30,13 +30,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "audit";
-  version = "4.2.1";
+  version = "4.2.2";
 
   src = fetchFromGitHub {
     owner = "linux-audit";
     repo = "audit-userspace";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W8VyeOYQGPAvvmQUe3F22u5ldWwIuxrVJ/sXyu0Qrl4=";
+    hash = "sha256-3ilvSBTCDmH8Ah1evMnWTPDJ281FAjgTBwPzMNY2W2k=";
   };
 
   postPatch = ''
