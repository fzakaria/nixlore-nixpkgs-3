From: "Tal Walter" <talw10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: 55.4.171 -> 63.4.107
Date: Sun, 30 Dec 2018 04:00:32 +0000
Message-ID: <53062.patch.9e1cd9582f81@nixpkgs.nixlore.dev>
In-Reply-To: <53062@nixpkgs.nixlore.dev>
References: <53062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53062/commits/9e1cd9582f81316050b69230cad9b1d0118a4dc6
X-GitHub-Login: talw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/dropbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 9862fe7576da..ce3141f0ef3a 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -7,7 +7,7 @@ assert lib.elem stdenv.hostPlatform.system platforms;
 # Dropbox client to bootstrap installation.
 # The client is self-updating, so the actual version may be newer.
 let
-  version = "55.4.171";
+  version = "63.4.107";
 
   arch = {
     "x86_64-linux" = "x86_64";
