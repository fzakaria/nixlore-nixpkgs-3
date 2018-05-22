From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] gnome-desktop-testing: update URL
Date: Tue, 22 May 2018 15:53:16 +0000
Message-ID: <40925.patch.f59f7c7efa2c@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925/commits/f59f7c7efa2c1bda05521bf3f752c937a1ec8e5e
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gnome-desktop-testing/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/gnome-desktop-testing/default.nix b/pkgs/development/tools/gnome-desktop-testing/default.nix
index 788310d5fe97..70b426dc5942 100644
--- a/pkgs/development/tools/gnome-desktop-testing/default.nix
+++ b/pkgs/development/tools/gnome-desktop-testing/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   name = "gnome-desktop-testing-${version}";
 
   src = fetchgit {
-    url = https://git.gnome.org/browse/gnome-desktop-testing;
+    url = https://gitlab.gnome.org/GNOME/gnome-desktop-testing.git;
     rev = "v${version}";
     sha256 = "1bcd8v101ynsv2p5swh30hnajjf6z8dxzd89h9racp847hgjgyxc";
   };
