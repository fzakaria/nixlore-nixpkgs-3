From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] zinit: 3.17.1 -> 3.17.2
Date: Sat, 19 Dec 2026 09:40:20 +0000
Message-ID: <604580.patch.51ee671a80c6@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/51ee671a80c62d26366faea8760f4af557953ead
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zinit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
index 4ca90c3b1732..94ad6c57ba7d 100644
--- a/pkgs/by-name/zi/zinit/package.nix
+++ b/pkgs/by-name/zi/zinit/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zinit";
-  version = "3.17.1";
+  version = "3.17.2";
 
   src = fetchFromGitHub {
     owner = "zdharma-continuum";
     repo = "zinit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oHhcsPDYoDppuOVc1zFWbBywRVXUkAbbhWDA8+c9FNs=";
+    hash = "sha256-HqpvHdDKZnV+C56o5wt2XMUIafCEQ9O09/kiicNxveI=";
   };
 
   outputs = [
