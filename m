From: =?utf-8?q?Miguel_Madrid_Menc=C3=ADa?= <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] girara: 0.2.7 -> 0.2.8
Date: Sun, 31 Dec 2017 01:14:59 +0000
Message-ID: <33223.patch.b28348dd74d7@nixpkgs.nixlore.dev>
In-Reply-To: <33223@nixpkgs.nixlore.dev>
References: <33223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33223/commits/b28348dd74d7c6b57c09c683527e12b2e2d89bc7
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/girara/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/girara/default.nix b/pkgs/applications/misc/girara/default.nix
index b6bb3c2fd83d..7fd3db860dfb 100644
--- a/pkgs/applications/misc/girara/default.nix
+++ b/pkgs/applications/misc/girara/default.nix
@@ -6,11 +6,11 @@ assert withBuildColors -> ncurses != null;
 
 stdenv.mkDerivation rec {
   name = "girara-${version}";
-  version = "0.2.7";
+  version = "0.2.8";
 
   src = fetchurl {
     url    = "http://pwmt.org/projects/girara/download/${name}.tar.gz";
-    sha256 = "1r9jbhf9n40zj4ddqv1q5spijpjm683nxg4hr5lnir4a551s7rlq";
+    sha256 = "18wss3sak3djip090v2vdbvq1mvkwcspfswc87zbvv3magihan98";
   };
 
   preConfigure = ''
