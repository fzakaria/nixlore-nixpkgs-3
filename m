From: "Emanuele Peruffo" <info@emanueleperuffo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.caffeine: ce0d0d4d3a9fed4b35b82cf59609a00502862271 -> unstable-2017-06-21
Date: Tue, 27 Jun 2017 12:38:57 +0000
Message-ID: <26901.patch.f2b1dd945292@nixpkgs.nixlore.dev>
In-Reply-To: <26901@nixpkgs.nixlore.dev>
References: <26901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26901/commits/f2b1dd94529299887a4698a9ce9a2190184a3a08
X-GitHub-Login: emanueleperuffo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/extensions/caffeine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/extensions/caffeine/default.nix b/pkgs/desktops/gnome-3/extensions/caffeine/default.nix
index 9d676cc92ca2..d556c5e55ca4 100644
--- a/pkgs/desktops/gnome-3/extensions/caffeine/default.nix
+++ b/pkgs/desktops/gnome-3/extensions/caffeine/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   name = "gnome-shell-extension-caffeine-${version}";
-  version = "ce0d0d4d3a9fed4b35b82cf59609a00502862271";
+  version = "unstable-2017-06-21";
 
   src = fetchFromGitHub {
     owner = "eonpatapon";
