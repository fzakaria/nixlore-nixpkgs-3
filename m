From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.mpv-webm: 0-unstable-2026-10-04 -> 0-unstable-2026-12-19
Date: Mon, 21 Dec 2026 23:36:35 +0000
Message-ID: <605766.patch.647a0aa13fda@nixpkgs.nixlore.dev>
In-Reply-To: <605766@nixpkgs.nixlore.dev>
References: <605766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605766/commits/647a0aa13fdad23acf875b5752d8edcb25534f49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/mpv-webm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix b/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
index 82233672ec97..e29bc5335ab3 100644
--- a/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
@@ -8,13 +8,13 @@
 
 buildLua {
   pname = "mpv-webm";
-  version = "0-unstable-2026-10-04";
+  version = "0-unstable-2026-12-19";
 
   src = fetchFromGitHub {
     owner = "ekisu";
     repo = "mpv-webm";
-    rev = "3d5dd61468a152b4f9c6a22d671573aef8d865ff";
-    hash = "sha256-b1s/8jli4QMOlVe6+lbu3N3qcFMqkWoGJvljl6zmLxs=";
+    rev = "e6109940e2ded1f424bf91472d6b2d50caf6def5";
+    hash = "sha256-qwnS/+U93COABqlx9QSq2vC6ncKzZMXdEz1H/yTgGls=";
   };
   passthru.updateScript = unstableGitUpdater {
     # only "latest" tag pointing at HEAD
