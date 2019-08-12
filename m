From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/30] seadrive-gui: remove unnecessary seadrive-daemon buildInput
Date: Mon, 12 Aug 2019 20:14:37 +0000
Message-ID: <66540.patch.743ef6e7f19e@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/743ef6e7f19eac09304f575000d9815e53c444e4
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/seadrive-gui/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/seadrive-gui/default.nix b/pkgs/applications/networking/seadrive-gui/default.nix
index a419ee14d6e3..a015c6dc79fc 100644
--- a/pkgs/applications/networking/seadrive-gui/default.nix
+++ b/pkgs/applications/networking/seadrive-gui/default.nix
@@ -40,7 +40,6 @@ stdenv.mkDerivation rec {
     pcre
     qttools
     qtwebengine
-    seadrive-daemon
   ];
 
   cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
