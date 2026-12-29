From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lerobot: 0.7.0 -> 0.7.1
Date: Tue, 29 Dec 2026 17:08:01 +0000
Message-ID: <609017.patch.ebb7d41fb5e2@nixpkgs.nixlore.dev>
In-Reply-To: <609017@nixpkgs.nixlore.dev>
References: <609017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609017/commits/ebb7d41fb5e2aa0f26f28c1a8cf094a72aecb0b2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/lerobot/compare/v0.7.0...v0.7.1

Changelog: https://github.com/huggingface/lerobot/releases/tag/v0.7.1
---
 pkgs/development/python-modules/lerobot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index f5925c247703..94ef8ce4c7d2 100644
--- a/pkgs/development/python-modules/lerobot/default.nix
+++ b/pkgs/development/python-modules/lerobot/default.nix
@@ -36,14 +36,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lerobot";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "lerobot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2NUijbKINcC1p+lSnLHMiKYl+0DZKxFHX5vFr25vlS4=";
+    hash = "sha256-C2PFbB+doULt56ZqXSMYoy+cQjEvpCwSGMtpLsXSU18=";
   };
 
   patches = [
