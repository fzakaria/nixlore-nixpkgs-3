From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msolve: 0.11.0 -> 0.12.0
Date: Sat, 19 Dec 2026 20:06:18 +0000
Message-ID: <604783.patch.78569b961d89@nixpkgs.nixlore.dev>
In-Reply-To: <604783@nixpkgs.nixlore.dev>
References: <604783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604783/commits/78569b961d898a81e5bc27986f71d8b3ebce975d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msolve/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/msolve/package.nix b/pkgs/by-name/ms/msolve/package.nix
index fb2f43769b7b..ebb12d6bdcb5 100644
--- a/pkgs/by-name/ms/msolve/package.nix
+++ b/pkgs/by-name/ms/msolve/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "msolve";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "algebraic-solving";
     repo = "msolve";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nrgXqX7WJX3YSO5XgbiLWCRtg0BX7WDMgD3N6UuEloA=";
+    hash = "sha256-3iM7dupufWzquL0SEv5MJbfbiGEu/H36myoFsy6VYAk=";
   };
 
   postPatch = ''
