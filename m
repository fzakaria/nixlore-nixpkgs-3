From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: 5.0.3 -> 5.0.4
Date: Fri, 18 Dec 2026 19:42:16 +0000
Message-ID: <604368.patch.3ce896af2b63@nixpkgs.nixlore.dev>
In-Reply-To: <604368@nixpkgs.nixlore.dev>
References: <604368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604368/commits/3ce896af2b63483df4416edf555c14dc7bc4173c
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mastodon/mastodon/releases/tag/v5.0.4
---
 pkgs/by-name/ma/mastodon/source.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon/source.nix b/pkgs/by-name/ma/mastodon/source.nix
index 5a8a488ae14a..e2178333bcd2 100644
--- a/pkgs/by-name/ma/mastodon/source.nix
+++ b/pkgs/by-name/ma/mastodon/source.nix
@@ -5,14 +5,14 @@
   patches ? [ ],
 }:
 let
-  version = "5.0.3";
+  version = "5.0.4";
 in
 applyPatches {
   src = fetchFromGitHub {
     owner = "mastodon";
     repo = "mastodon";
     rev = "v${version}";
-    hash = "sha256-pysyf5TfauvLAzdmnD3TH3XusTTCk4tcAqbnEbA1MaY=";
+    hash = "sha256-bA1p8UGtDtTd3dbY2tNk0I5w0aOh16DyrqxouB5A2fM=";
     passthru = {
       inherit version;
       yarnHash = "sha256-XQWdnjW5aU5o6t083akD23TK/wmCJd3poSv+We4DuUI=";
