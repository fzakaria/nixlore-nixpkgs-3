From: "Tyler Langlois" <tjl@byu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-youtube: add maintainer tylerjl
Date: Tue, 29 Dec 2026 00:55:50 +0000
Message-ID: <608752.patch.ff72c579c595@nixpkgs.nixlore.dev>
In-Reply-To: <608752@nixpkgs.nixlore.dev>
References: <608752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608752/commits/ff72c579c595d5325cd8b19d73e253db13c31d98
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/youtube.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
index dc9aaaaaae7a..4fc71e7b717d 100644
--- a/pkgs/applications/audio/mopidy/youtube.nix
+++ b/pkgs/applications/audio/mopidy/youtube.nix
@@ -67,6 +67,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     description = "Mopidy extension for playing music from YouTube";
     homepage = "https://github.com/natumbri/mopidy-youtube";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [
+      lib.maintainers.tylerjl
+    ];
   };
 })
