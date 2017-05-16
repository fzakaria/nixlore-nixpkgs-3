From: "Paul" <paulll.lucas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eventstore 3.5.0 -> 3.9.4
Date: Tue, 16 May 2017 01:00:49 +0000
Message-ID: <25816.patch.41e07e588a03@nixpkgs.nixlore.dev>
In-Reply-To: <25816@nixpkgs.nixlore.dev>
References: <25816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25816/commits/41e07e588a0330d523df8443f9603de553f7d775
X-GitHub-Login: paullucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/eventstore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/eventstore/default.nix b/pkgs/servers/nosql/eventstore/default.nix
index 572cfe1f17d6..60c1ac64e828 100644
--- a/pkgs/servers/nosql/eventstore/default.nix
+++ b/pkgs/servers/nosql/eventstore/default.nix
@@ -5,12 +5,12 @@
 
 stdenv.mkDerivation rec {
   name = "EventStore-${version}";
-  version = "3.5.0";
+  version = "3.9.4";
   src = fetchFromGitHub {
     owner  = "EventStore";
     repo   = "EventStore";
     rev    = "oss-v${version}";
-    sha256 = "0dp5914hxwdzw62q49wavqfqkw3jy0dvml09y7gh8frnbiajcxq9";
+    sha256 = "1mi0qzxpc8342dikx039qgy3wqyskk67c8awbsx7x3ljxkifi807";
   };
 
   buildPhase = ''
