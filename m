From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkg: 2.7.5 -> 2.10.0
Date: Mon, 20 Jul 2026 13:29:31 +0000
Message-ID: <543851.patch.eba38a288a87@nixpkgs.nixlore.dev>
In-Reply-To: <543851@nixpkgs.nixlore.dev>
References: <543851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543851/commits/eba38a288a875dd0f12e755df118e95b0b467f25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pk/pkg/package.nix b/pkgs/by-name/pk/pkg/package.nix
index b32e3476175d..76d0412ce22d 100644
--- a/pkgs/by-name/pk/pkg/package.nix
+++ b/pkgs/by-name/pk/pkg/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pkg";
-  version = "2.7.5";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "freebsd";
     repo = "pkg";
     rev = finalAttrs.version;
-    hash = "sha256-t1Mvnw6dRbKgUjxSnm4OSbq8HN6e/0q2MqUlgNB+amw=";
+    hash = "sha256-6AmdvBUfLjQLrZRU3mgGACw253qRokOg41O8VvJpTjs=";
   };
 
   setOutputFlags = false;
