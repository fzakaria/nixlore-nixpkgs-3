From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.sponsorblock-minimal: adopt
Date: Mon, 21 Dec 2026 13:54:39 +0000
Message-ID: <605552.patch.d2431483924b@nixpkgs.nixlore.dev>
In-Reply-To: <605552@nixpkgs.nixlore.dev>
References: <605552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605552/commits/d2431483924b8981200a2a810992aa114ed253e3
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this and its maintainerless, so adopt to prevent removal
---
 pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix b/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix
index 0a4004ea4b1b..af4b5a175a3e 100644
--- a/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix
+++ b/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix
@@ -31,6 +31,6 @@ buildLua {
     homepage = "https://codeberg.org/jouni/mpv_sponsorblock_minimal";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.ninelore ];
   };
 }
