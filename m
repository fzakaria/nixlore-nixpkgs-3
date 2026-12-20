From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.calendar-agenda: 1.2.1 -> 1.4.5
Date: Sun, 20 Dec 2026 09:59:57 +0000
Message-ID: <605012.patch.48c3eaf3f2cb@nixpkgs.nixlore.dev>
In-Reply-To: <605012@nixpkgs.nixlore.dev>
References: <605012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605012/commits/48c3eaf3f2cb960f31bb2f72fb47419b14de3337
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..472a8067fc3d 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -64,10 +64,10 @@ in
 
   calendar-agenda = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-calendar-agenda";
-    version = "1.2.1";
+    version = "1.4.5";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/calendar-agenda/${finalAttrs.version}";
-      hash = "sha256-p6RIndNGifU70JadAbWmTT5RE2kOgEVmXKCaa6CkFp0=";
+      hash = "sha256-noCpoXPEfwNbX6dkSFIrlGbF75CbDeRwo727sRu+87k=";
       extension = "zip";
       stripRoot = false;
     };
