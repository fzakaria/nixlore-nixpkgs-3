From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-shell: 2.2.0 -> 2.3.0
Date: Mon, 21 Dec 2026 16:02:27 +0000
Message-ID: <605596.patch.a8f958b7e9d5@nixpkgs.nixlore.dev>
In-Reply-To: <605596@nixpkgs.nixlore.dev>
References: <605596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605596/commits/a8f958b7e9d5a16af6039f3ef07ed39cb94411dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18a91ddd0eccc83fd74456a85a6692664f1f4845)
---
 pkgs/by-name/ni/nixos-shell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-shell/package.nix b/pkgs/by-name/ni/nixos-shell/package.nix
index 237195bb2014..ef1f0c22057c 100644
--- a/pkgs/by-name/ni/nixos-shell/package.nix
+++ b/pkgs/by-name/ni/nixos-shell/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nixos-shell";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "nixos-shell";
     rev = finalAttrs.version;
-    sha256 = "sha256-sVlbbhRVpAJ8fcjdwJFXlw9MOpb9aqFmAzDCzDi0jqo=";
+    sha256 = "sha256-oeUc3lTr0PtqHYX0Kwt5GwA3ZToIlDniR0LLSKGh2KQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
