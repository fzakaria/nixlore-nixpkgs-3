From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] salut_a_toi: Fix typo in build phase
Date: Tue, 16 Aug 2016 22:20:06 +0000
Message-ID: <17783.patch.c47eb4a43a9a@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783/commits/c47eb4a43a9ab338c26b6b05d59ad0cb90507ed1
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/salut-a-toi/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/salut-a-toi/default.nix b/pkgs/applications/networking/instant-messengers/salut-a-toi/default.nix
index d442addaeaa4..78814fcb4b22 100644
--- a/pkgs/applications/networking/instant-messengers/salut-a-toi/default.nix
+++ b/pkgs/applications/networking/instant-messengers/salut-a-toi/default.nix
@@ -26,7 +26,7 @@ in stdenv.mkDerivation rec {
   '';
 
   buildPhase = ''
-    ${python.interpreter}setup.py build
+    ${python.interpreter} setup.py build
   '';
 
   installPhase = ''
