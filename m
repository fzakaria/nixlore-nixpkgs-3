From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: 5.0.2 -> 5.0.3
Date: Thu, 17 Dec 2026 17:21:27 +0000
Message-ID: <603849.patch.44d2545ce8ae@nixpkgs.nixlore.dev>
In-Reply-To: <603849@nixpkgs.nixlore.dev>
References: <603849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603849/commits/44d2545ce8ae48f4b673bb1830a006bd3ae111f6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mastodon/mastodon/releases/tag/v5.0.3
Diff: https://github.com/mastodon/mastodon/compare/v5.0.2...v5.0.3
---
 pkgs/by-name/ma/mastodon/source.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon/source.nix b/pkgs/by-name/ma/mastodon/source.nix
index 5e670cca250a..5a8a488ae14a 100644
--- a/pkgs/by-name/ma/mastodon/source.nix
+++ b/pkgs/by-name/ma/mastodon/source.nix
@@ -5,14 +5,14 @@
   patches ? [ ],
 }:
 let
-  version = "5.0.2";
+  version = "5.0.3";
 in
 applyPatches {
   src = fetchFromGitHub {
     owner = "mastodon";
     repo = "mastodon";
     rev = "v${version}";
-    hash = "sha256-md7bClysSB+LuKPGi3l0s4iJD/DDIj5oMythYhe9yrg=";
+    hash = "sha256-pysyf5TfauvLAzdmnD3TH3XusTTCk4tcAqbnEbA1MaY=";
     passthru = {
       inherit version;
       yarnHash = "sha256-XQWdnjW5aU5o6t083akD23TK/wmCJd3poSv+We4DuUI=";
