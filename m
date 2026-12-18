From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.material-you-utilities: 2.2.2 -> 2.2.3
Date: Fri, 18 Dec 2026 03:44:39 +0000
Message-ID: <604050.patch.6f2bcb39496f@nixpkgs.nixlore.dev>
In-Reply-To: <604050@nixpkgs.nixlore.dev>
References: <604050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604050/commits/6f2bcb39496fd9cf95fb4b2ba81189f71adf226e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../material-you-utilities/package.nix                      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
index 4745ff579aad..52cec1c17e4d 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "material-you-utilities";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "Nerwyn";
     repo = "material-you-utilities";
     tag = version;
-    hash = "sha256-KZGe1hAcAXJKe6ClnBKmgv7AFjI3ZGVGpoD/QJk17IM=";
+    hash = "sha256-hMo3+21DFzz+KxoYIJc/s1/XnFd7VKV6pxiXa2A8tMw=";
   };
 
-  npmDepsHash = "sha256-gWMem4zntxHSZWWuP/SDPMzeiLYwpKR9VgFeslufcYM=";
+  npmDepsHash = "sha256-MYaftr3mwkJupZg5GkiauQW7CaS3uIfpzoPkm7jk5ys=";
 
   installPhase = ''
     runHook preInstall
