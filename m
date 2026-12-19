From: "tri-ler" <tylerh689@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octoprint.plugins.octopod: 0.3.18 -> 0.3.21
Date: Sat, 19 Dec 2026 07:19:02 +0000
Message-ID: <604553.patch.03105fc2a038@nixpkgs.nixlore.dev>
In-Reply-To: <604553@nixpkgs.nixlore.dev>
References: <604553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604553/commits/03105fc2a0386a17e7c16141ab7916f5be86829e
X-GitHub-Login: tri-ler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gdombiak/OctoPrint-OctoPod/releases/tag/0.3.21
Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index df07ed716caa..26ea89d5c134 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -361,14 +361,14 @@ in
 
   octopod = buildPlugin rec {
     pname = "octopod";
-    version = "0.3.18";
+    version = "0.3.21";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "gdombiak";
       repo = "OctoPrint-OctoPod";
       rev = version;
-      sha256 = "sha256-HLR5402hFlUX0MLg3HXE7bIHKNnOI0buGAViqDt8mLc=";
+      sha256 = "sha256-RZaHvJWSB0TaNklA7N+k/AJOkDhtIZwfcI0/SCjLg3E=";
     };
 
     propagatedBuildInputs = with super; [ pillow ];
