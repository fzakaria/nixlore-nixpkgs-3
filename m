From: "James Alexander Feldman-Crough" <alex@fldcr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove redundant "fetchSubmodules" attr
Date: Sat, 28 Jan 2017 02:52:20 +0000
Message-ID: <22222.patch.2ad43792ad51@nixpkgs.nixlore.dev>
In-Reply-To: <22222@nixpkgs.nixlore.dev>
References: <22222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22222/commits/2ad43792ad511cc051b7f9d1dc380737a7b5a53f
X-GitHub-Login: afldcr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polybar/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
index ef08ad2f1b4d..aceaf43ac976 100644
--- a/pkgs/applications/misc/polybar/default.nix
+++ b/pkgs/applications/misc/polybar/default.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation rec {
       url = "https://github.com/jaagr/polybar";
       rev = "1f31870d43f5cd87a5529a55b1d2d3e64105e0af";
       sha256 = "1nhj4npqhs6zy161931sbdi52gz6163lik0wri9wr122sjf90jas";
-      fetchSubmodules = true;
     };
 
     meta = with stdenv.lib; {
