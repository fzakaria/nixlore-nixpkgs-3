From: "Polina Vishneva" <poli@0iq.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linearmouse: 0.12.0 -> 0.13.0
Date: Wed, 09 Dec 2026 15:27:03 +0000
Message-ID: <599877.patch.cbb84175bdda@nixpkgs.nixlore.dev>
In-Reply-To: <599877@nixpkgs.nixlore.dev>
References: <599877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599877/commits/cbb84175bddabfd56611bbe72d342b3c09165a1b
X-GitHub-Login: poli0iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linearmouse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linearmouse/package.nix b/pkgs/by-name/li/linearmouse/package.nix
index 4062ca9bb7eb..10179c922ce4 100644
--- a/pkgs/by-name/li/linearmouse/package.nix
+++ b/pkgs/by-name/li/linearmouse/package.nix
@@ -10,11 +10,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   pname = "linearmouse";
 
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchurl {
     url = "https://github.com/linearmouse/linearmouse/releases/download/v${finalAttrs.version}/LinearMouse.dmg";
-    hash = "sha256-r/UPPIGM7VpOIqYXTIcuMiN5fUMmP+ZH1/lV+b4Pzzw=";
+    hash = "sha256-YJJ21dt5h0A0yUaaTrVszebtb9AcUkBPQf1LSTBCeJs=";
   };
 
   # linearmouse is apfs for some reason and undmg doesnt support that lol
