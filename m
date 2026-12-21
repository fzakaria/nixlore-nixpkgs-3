From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cherry-studio: 2.2.8 -> 2.2.9
Date: Mon, 21 Dec 2026 02:09:25 +0000
Message-ID: <605313.patch.48c750f7ff39@nixpkgs.nixlore.dev>
In-Reply-To: <605313@nixpkgs.nixlore.dev>
References: <605313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605313/commits/48c750f7ff390a7888c5c2dfd4a315300f62915e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cherry-studio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
index 123ddc3c063e..344f271db8e5 100644
--- a/pkgs/by-name/ch/cherry-studio/package.nix
+++ b/pkgs/by-name/ch/cherry-studio/package.nix
@@ -48,13 +48,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cherry-studio";
-  version = "2.2.8";
+  version = "2.2.9";
 
   src = fetchFromGitHub {
     owner = "CherryHQ";
     repo = "cherry-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CmmhE0iEkm9VPpRzZLsskEgxCW0rcpWloyOf9q9q3Js=";
+    hash = "sha256-VeHH4Kt7OUd5WsGfzpdxy9/efixqNMm5DhmebXpncdo=";
   };
 
   patches = [
