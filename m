From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] sway-beta: remove -beta from pname
Date: Mon, 22 Oct 2018 16:43:16 +0000
Message-ID: <48829.patch.23b1388ae99f@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829/commits/23b1388ae99f5919e1014028c0b523e5d48d5cbf
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/beta.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/sway/beta.nix b/pkgs/applications/window-managers/sway/beta.nix
index 5fc2b6e337c3..ab6de7a464c8 100644
--- a/pkgs/applications/window-managers/sway/beta.nix
+++ b/pkgs/applications/window-managers/sway/beta.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
-  pname = "sway-beta";
+  pname = "sway";
   version = "1.0-beta.1";
 
   src = fetchFromGitHub {
