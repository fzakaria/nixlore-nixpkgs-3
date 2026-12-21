From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bgpq3: 0.1.38 -> 0.1.39
Date: Mon, 21 Dec 2026 13:00:32 +0000
Message-ID: <605518.patch.a285daab646f@nixpkgs.nixlore.dev>
In-Reply-To: <605518@nixpkgs.nixlore.dev>
References: <605518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605518/commits/a285daab646ff36044d01f1749ccd725eea68cfe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bg/bgpq3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bg/bgpq3/package.nix b/pkgs/by-name/bg/bgpq3/package.nix
index 635afb626d06..7d28a1c0d417 100644
--- a/pkgs/by-name/bg/bgpq3/package.nix
+++ b/pkgs/by-name/bg/bgpq3/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bgpq3";
-  version = "0.1.38";
+  version = "0.1.39";
 
   src = fetchFromGitHub {
     owner = "snar";
     repo = "bgpq3";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rqZI7yqlVHfdRTOsA5V6kzJ2TGCy8mp6yP+rzsQX9Yc=";
+    hash = "sha256-MQVeAWAtgMldrDBXqeZIzcvqEQ9Jl6KIZ20mLkb5snc=";
   };
 
   meta = {
