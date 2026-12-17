From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listenbrainz-mpd: 2.6.0 -> 2.6.1
Date: Thu, 17 Dec 2026 17:30:28 +0000
Message-ID: <603856.patch.5e0b062351f6@nixpkgs.nixlore.dev>
In-Reply-To: <603856@nixpkgs.nixlore.dev>
References: <603856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603856/commits/5e0b062351f6751b63dccc3f36f90bc7ab1ba927
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217173028.e9EYDmRHw97hc1IyeyYsqGXed3Rhyeb-rtPd520mQsI@z>

---
 pkgs/by-name/li/listenbrainz-mpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/listenbrainz-mpd/package.nix b/pkgs/by-name/li/listenbrainz-mpd/package.nix
index e00bcb384566..3a05061aaa37 100644
--- a/pkgs/by-name/li/listenbrainz-mpd/package.nix
+++ b/pkgs/by-name/li/listenbrainz-mpd/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "listenbrainz-mpd";
-  version = "2.6.0";
+  version = "2.6.1";
 
   src = fetchFromCodeberg {
     owner = "elomatreb";
     repo = "listenbrainz-mpd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hrQihozxUie3hq980axioMVABAW0grx27/jAefgfqxM=";
+    hash = "sha256-92BUHl63PwIQIrAmmSbZ/oxpgry/YUDCfBafjbXBVVU=";
   };
 
-  cargoHash = "sha256-9ftZusoJEvInOEaWIzm6KskJKN6KUMSVP9jNOA0GBvA=";
+  cargoHash = "sha256-MH6rjuGruKeUz+DzYdsuYlMWYS4kMgtqL4eTOkuEPQA=";
 
   nativeBuildInputs = [
     pkg-config
