From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-pre-gyp: 2.0.1 -> 3.0.0
Date: Thu, 17 Dec 2026 21:06:28 +0000
Message-ID: <603926.patch.de1b1250aa2a@nixpkgs.nixlore.dev>
In-Reply-To: <603926@nixpkgs.nixlore.dev>
References: <603926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603926/commits/de1b1250aa2a209fcac78e67a42c178b21581ab5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/node-pre-gyp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-pre-gyp/package.nix b/pkgs/by-name/no/node-pre-gyp/package.nix
index b0f6a990dea4..552455455d55 100644
--- a/pkgs/by-name/no/node-pre-gyp/package.nix
+++ b/pkgs/by-name/no/node-pre-gyp/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "node-pre-gyp";
-  version = "2.0.1";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "mapbox";
     repo = "node-pre-gyp";
     tag = "v${version}";
-    hash = "sha256-9MADe6oY28MBAdQsu/ddVveZYwD4xeVNKUffhcvK+Q0=";
+    hash = "sha256-fVyN/itrAYbXSNVz1ZPR62+L9EFa1eQTtVWn+PQoMAk=";
   };
 
-  npmDepsHash = "sha256-yNu66HlkOVsYv60saTf7M4QuN9B2euYFu5WB7UAwhUw=";
+  npmDepsHash = "sha256-qPCXdt13OwC32oJdwX3136JmUYPWFAgNGYuyQm7+S1Y=";
 
   dontNpmBuild = true;
 
