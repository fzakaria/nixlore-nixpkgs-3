From: "Sam Wilson" <swilson@offchainlabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] google-play: update license
Date: Thu, 24 Dec 2026 17:29:55 +0000
Message-ID: <606981.patch.0c1607e8dc15@nixpkgs.nixlore.dev>
In-Reply-To: <606981@nixpkgs.nixlore.dev>
References: <606981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606981/commits/0c1607e8dc156bd180ea6b691b9c70cb03b952a6
X-GitHub-Login: SamWilsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-play/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-play/package.nix b/pkgs/by-name/go/google-play/package.nix
index ea2d659147b4..2868fb075fff 100644
--- a/pkgs/by-name/go/google-play/package.nix
+++ b/pkgs/by-name/go/google-play/package.nix
@@ -28,8 +28,7 @@ buildGoModule rec {
   meta = {
     description = "CLI app to download APK from Google Play or send API requests";
     maintainers = with lib.maintainers; [ ulysseszhan ];
-    # https://polyformproject.org/licenses/noncommercial/1.0.0
-    license = lib.licenses.unfree;
+    license = lib.licenses.polyformNoncommercial100;
     homepage = "https://github.com/UlyssesZh/google-play";
     mainProgram = "play";
     platforms = lib.platforms.unix;
