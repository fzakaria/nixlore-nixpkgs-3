From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: 4.6.15 -> 4.6.16
Date: Fri, 18 Dec 2026 15:07:12 +0000
Message-ID: <604248.patch.e69d0eaaa9f2@nixpkgs.nixlore.dev>
In-Reply-To: <604248@nixpkgs.nixlore.dev>
References: <604248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604248/commits/e69d0eaaa9f298a839f7b986bf5b5f1479d9162f
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mastodon/mastodon/releases/tag/v4.6.16
---
 pkgs/by-name/ma/mastodon/source.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon/source.nix b/pkgs/by-name/ma/mastodon/source.nix
index e0e51db67666..e1cbe8c89594 100644
--- a/pkgs/by-name/ma/mastodon/source.nix
+++ b/pkgs/by-name/ma/mastodon/source.nix
@@ -5,14 +5,14 @@
   patches ? [ ],
 }:
 let
-  version = "4.6.15";
+  version = "4.6.16";
 in
 applyPatches {
   src = fetchFromGitHub {
     owner = "mastodon";
     repo = "mastodon";
     rev = "v${version}";
-    hash = "sha256-Z/HKcO7Up9c/3Cw1ljTTYbTksUyrZ8scbut0KbIl7uU=";
+    hash = "sha256-uwfZUtUbH54hkViXiXA1pKR9pu4URJogjix2Rcduqh8=";
     passthru = {
       inherit version;
       yarnHash = "sha256-VlOG91ZuO+1UXTbtwIrYUbqHjmSfPSfLhrf4TxCJqJ0=";
