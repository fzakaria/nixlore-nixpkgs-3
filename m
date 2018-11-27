From: "Scalavision" <scalavision@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] changed echo to comment in unpackPhase to avoid unessecary noise
Date: Tue, 27 Nov 2018 12:51:12 +0000
Message-ID: <51110.patch.780fc5ede2a4@nixpkgs.nixlore.dev>
In-Reply-To: <51110@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110/commits/780fc5ede2a4434d2768a743e852473c59e2e1fc
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/mill/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
index ca9225fbac63..933a7e56cca2 100644
--- a/pkgs/development/tools/build-managers/mill/default.nix
+++ b/pkgs/development/tools/build-managers/mill/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ jre ] ;
 
   unpackPhase = ''
-    echo "Skipping unpackphase, nothing to unpack"
+    # Skipping unpackphase, nothing to unpack
   '';
 
   dontConfigure = true;
