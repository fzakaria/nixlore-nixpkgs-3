From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] sabnzbd: add booxter as maintainer
Date: Mon, 21 Dec 2026 19:37:14 +0000
Message-ID: <605668.patch.1c25da1fc28a@nixpkgs.nixlore.dev>
In-Reply-To: <605668@nixpkgs.nixlore.dev>
References: <605668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605668/commits/1c25da1fc28a1b3de9ae9f286a1291b5c4f258f3
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221193714.dRK8e8jy879PA_S5K-_p_Pg4Ij777XgO3ucT6gCFJ2E@z>

---
 pkgs/by-name/sa/sabnzbd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 6e889dea8bc4..f79ced345995 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -99,6 +99,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
+      booxter
       jojosch
     ];
     mainProgram = "sabnzbd";
