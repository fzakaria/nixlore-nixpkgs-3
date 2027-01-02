From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geos: 3.14.1 -> 3.14.2
Date: Sat, 02 Jan 2027 12:31:34 +0000
Message-ID: <610530.patch.9982e3eaf13e@nixpkgs.nixlore.dev>
In-Reply-To: <610530@nixpkgs.nixlore.dev>
References: <610530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610530/commits/9982e3eaf13e3f94469cb79530e8d81b28497616
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geos/package.nix b/pkgs/by-name/ge/geos/package.nix
index 18f5205b59a9..1a5f5d51a5c6 100644
--- a/pkgs/by-name/ge/geos/package.nix
+++ b/pkgs/by-name/ge/geos/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "geos";
-  version = "3.14.1";
+  version = "3.14.2";
 
   src = fetchFromGitHub {
     owner = "libgeos";
     repo = "geos";
     tag = finalAttrs.version;
-    hash = "sha256-lOf14Qva/bbbiywbSE7GbkDQftjY0RudTOaqjllnsj4=";
+    hash = "sha256-xVQyKC7X+mORragHClyL/6MplbMY6tZnM8ZdTa+e8GI=";
   };
 
   nativeBuildInputs = [ cmake ];
