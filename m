From: "Tyler Langlois" <tjl@byu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-jellyfin: add maintainer tylerjl
Date: Tue, 29 Dec 2026 00:57:08 +0000
Message-ID: <608755.patch.252037755120@nixpkgs.nixlore.dev>
In-Reply-To: <608755@nixpkgs.nixlore.dev>
References: <608755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608755/commits/25203775512053d507147505fee51520bc44a945
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/jellyfin.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
index 57bfca98893d..e0700d3e96f6 100644
--- a/pkgs/applications/audio/mopidy/jellyfin.nix
+++ b/pkgs/applications/audio/mopidy/jellyfin.nix
@@ -32,6 +32,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/jellyfin/mopidy-jellyfin";
     description = "Mopidy extension for playing audio files from Jellyfin";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.pstn ];
+    maintainers = [
+      lib.maintainers.pstn
+      lib.maintainers.tylerjl
+    ];
   };
 })
