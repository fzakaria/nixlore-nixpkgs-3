From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] do-agent: 3.18.18 -> 3.18.19
Date: Tue, 22 Dec 2026 22:51:18 +0000
Message-ID: <606187.patch.684fe1db22a5@nixpkgs.nixlore.dev>
In-Reply-To: <606187@nixpkgs.nixlore.dev>
References: <606187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606187/commits/684fe1db22a5b1140ad3729022957659fcd81cdc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222225118.vV7u-2odD0-F5wBlhmmtNwMKlh4O2Ki9U9nrjSzqH2g@z>

---
 pkgs/by-name/do/do-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/do-agent/package.nix b/pkgs/by-name/do/do-agent/package.nix
index 950fff649d78..f74e2c7487dc 100644
--- a/pkgs/by-name/do/do-agent/package.nix
+++ b/pkgs/by-name/do/do-agent/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "do-agent";
-  version = "3.18.18";
+  version = "3.18.19";
 
   src = fetchFromGitHub {
     owner = "digitalocean";
     repo = "do-agent";
     tag = finalAttrs.version;
-    sha256 = "sha256-UsEktFMoGN2Draf6/tG6fCyGY1adzyK3eos4607FE0o=";
+    sha256 = "sha256-dWfWsQOvPk6trIvzqMLXQKLsJ0w7XRBCW/3T1KQig28=";
   };
 
   ldflags = [
