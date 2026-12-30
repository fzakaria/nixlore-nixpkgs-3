From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listenbrainz-mpd: 2.6.1 -> 2.6.2
Date: Wed, 30 Dec 2026 00:15:58 +0000
Message-ID: <609209.patch.e7019ed8d754@nixpkgs.nixlore.dev>
In-Reply-To: <609209@nixpkgs.nixlore.dev>
References: <609209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609209/commits/e7019ed8d7546ba11fd0e946d89be0c2f07dc6ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/listenbrainz-mpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/listenbrainz-mpd/package.nix b/pkgs/by-name/li/listenbrainz-mpd/package.nix
index 3a05061aaa37..857dc579290d 100644
--- a/pkgs/by-name/li/listenbrainz-mpd/package.nix
+++ b/pkgs/by-name/li/listenbrainz-mpd/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "listenbrainz-mpd";
-  version = "2.6.1";
+  version = "2.6.2";
 
   src = fetchFromCodeberg {
     owner = "elomatreb";
     repo = "listenbrainz-mpd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-92BUHl63PwIQIrAmmSbZ/oxpgry/YUDCfBafjbXBVVU=";
+    hash = "sha256-cCp+BjUOvOLHk51/P9UoU7Q5tKSJKQMEJWTonD80/Ec=";
   };
 
-  cargoHash = "sha256-MH6rjuGruKeUz+DzYdsuYlMWYS4kMgtqL4eTOkuEPQA=";
+  cargoHash = "sha256-S+ZRydu/BpYcQKqqrKqjWI39htYQitU6IuCxfIBDhbk=";
 
   nativeBuildInputs = [
     pkg-config
