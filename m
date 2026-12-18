From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mobile-broadband-provider-info: add gnome team
Date: Fri, 18 Dec 2026 20:56:35 +0000
Message-ID: <604399.patch.5a5127ceff0d@nixpkgs.nixlore.dev>
In-Reply-To: <604399@nixpkgs.nixlore.dev>
References: <604399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604399/commits/5a5127ceff0dd76325c219b79d469ed5ba9bda3f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mobile-broadband-provider-info/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix b/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
index 20058aa6a22d..d8ee237dcbc6 100644
--- a/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
+++ b/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.gnome.org/GNOME/mobile-broadband-provider-info";
     changelog = "https://gitlab.gnome.org/GNOME/mobile-broadband-provider-info/-/blob/${version}/NEWS?ref_type=tags";
     license = lib.licenses.publicDomain;
-    maintainers = [ ];
+    teams = [ lib.teams.gnome ];
     platforms = lib.platforms.all;
   };
 }
