From: "bugworm" <bugworm@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Repaced link to releases
Date: Sun, 09 Jul 2017 20:01:20 +0000
Message-ID: <27266.patch.a22eff88312d@nixpkgs.nixlore.dev>
In-Reply-To: <27266@nixpkgs.nixlore.dev>
References: <27266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27266/commits/a22eff88312d7d08e3cfcfbd8d5a44fbb33d3292
X-GitHub-Login: bugworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/antigen/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/antigen/default.nix b/pkgs/shells/antigen/default.nix
index 6e0e705af669..b43f2d305701 100644
--- a/pkgs/shells/antigen/default.nix
+++ b/pkgs/shells/antigen/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   version = "2.2.1";
-  name = "antigen";
+  name = "antigen-${version}";
 
   src = fetchurl {
-    url = "git.io/antigen";
-    sha256 = "0phnijkdl6w3cfbwakdvc86hazdn6y42bqnr1g3wynax5jr56xqm";
+    url = "https://github.com/zsh-users/antigen/releases/download/v${version}/antigen.zsh";
+    sha256 = "0s32280ak0gd0rr66g5dj6r5px0si8w47bcxlqfpaijg7i8xk1i7";
   };
   phases = "installPhase";
 
