From: "Rishab Garg" <mail@rishab-garg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestion from @connor-grady
Date: Fri, 18 Dec 2026 02:32:58 +0000
Message-ID: <604033.patch.aafd5415f61c@nixpkgs.nixlore.dev>
In-Reply-To: <604033@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033/commits/aafd5415f61ca05adf9ccb2ed41e55878de14ab2
X-GitHub-Login: RisGar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Connor Grady <50903811+connor-grady@users.noreply.github.com>
---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index eb115fb22dea..63b8a74bffa5 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -35,7 +35,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       jellyfin-apiclient-python
       python3Packages.mpv
       pillow
-
       python-mpv-jsonipc
       requests
 
