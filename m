From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent: 5.3.1 -> 5.3.2
Date: Wed, 30 Dec 2026 10:59:07 +0000
Message-ID: <609388.patch.eff231c1961c@nixpkgs.nixlore.dev>
In-Reply-To: <609388@nixpkgs.nixlore.dev>
References: <609388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609388/commits/eff231c1961c0b752143c52818e20d3b28a3b1f0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qbittorrent/qBittorrent/compare/release-5.3.1...release-5.3.2

Changelog: https://github.com/qbittorrent/qBittorrent/blob/release-5.3.2/Changelog
(cherry picked from commit 3a27cc4cc5db33adcb0c19d026222aafa15146bc)
---
 pkgs/by-name/qb/qbittorrent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
index a34478e25eb2..71890d00b562 100644
--- a/pkgs/by-name/qb/qbittorrent/package.nix
+++ b/pkgs/by-name/qb/qbittorrent/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qbittorrent" + lib.optionalString (!guiSupport) "-nox";
-  version = "5.3.1";
+  version = "5.3.2";
 
   src = fetchFromGitHub {
     owner = "qbittorrent";
     repo = "qBittorrent";
     rev = "release-${finalAttrs.version}";
-    hash = "sha256-43NoIGRffMymytIKMy1xnd4KY7vPf0BjmnTSXwBPtuY=";
+    hash = "sha256-i58l3seyScSVgneXQsuJbv5Thc9Kjjsn5CmGfSXZ59Y=";
   };
 
   nativeBuildInputs = [
