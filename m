From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.material-you-utilities: 2.2.3 -> 2.2.7
Date: Wed, 30 Dec 2026 09:51:52 +0000
Message-ID: <609369.patch.938deafaf220@nixpkgs.nixlore.dev>
In-Reply-To: <609369@nixpkgs.nixlore.dev>
References: <609369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609369/commits/938deafaf2204eec50b776bc0b2dc0c3ee1601b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../material-you-utilities/package.nix                      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
index 52cec1c17e4d..0b5b9522fd95 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "material-you-utilities";
-  version = "2.2.3";
+  version = "2.2.7";
 
   src = fetchFromGitHub {
     owner = "Nerwyn";
     repo = "material-you-utilities";
     tag = version;
-    hash = "sha256-hMo3+21DFzz+KxoYIJc/s1/XnFd7VKV6pxiXa2A8tMw=";
+    hash = "sha256-H004v3oaZweguIM+oLdXbTlrAs9XOv3O4rOkk5odw4U=";
   };
 
-  npmDepsHash = "sha256-MYaftr3mwkJupZg5GkiauQW7CaS3uIfpzoPkm7jk5ys=";
+  npmDepsHash = "sha256-MW95Bn2Tz35+OVQ/BPiVql9ia7vwh8fL/jyZJDWUpng=";
 
   installPhase = ''
     runHook preInstall
