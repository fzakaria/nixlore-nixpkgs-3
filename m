From: "bencahill" <other@benjamincahill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvpy: Add platforms
Date: Tue, 20 Aug 2013 21:57:50 +0000
Message-ID: <849.patch.f8240030f11b@nixpkgs.nixlore.dev>
In-Reply-To: <849@nixpkgs.nixlore.dev>
References: <849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/849/commits/f8240030f11bc84f78db06995c1791d70ab92177
X-GitHub-Login: bencahill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nvpy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/nvpy/default.nix b/pkgs/applications/misc/nvpy/default.nix
index 2eb25ac83fe8..9b11d1f8118d 100644
--- a/pkgs/applications/misc/nvpy/default.nix
+++ b/pkgs/applications/misc/nvpy/default.nix
@@ -29,6 +29,7 @@ buildPythonPackage rec {
   meta = {
     description = "A simplenote-syncing note-taking tool inspired by Notational Velocity";
     homepage = "https://github.com/cpbotha/nvpy";
+    platforms = stdenv.lib.platforms.linux;
     license = pkgs.lib.licenses.bsd3;
   };
 }
