From: "Matthew Sackman" <matthew@rabbitmq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] Add license details.
Date: Fri, 28 Feb 2014 15:49:38 +0000
Message-ID: <1852.patch.0a9a13ba69f3@nixpkgs.nixlore.dev>
In-Reply-To: <1852@nixpkgs.nixlore.dev>
References: <1852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1852/commits/0a9a13ba69f3a5ef34258bea2230975edb642803
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/serfdom/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/serfdom/default.nix b/pkgs/servers/serfdom/default.nix
index 6e189f1d3ce1..425c49a36449 100644
--- a/pkgs/servers/serfdom/default.nix
+++ b/pkgs/servers/serfdom/default.nix
@@ -99,8 +99,9 @@ in
     '';
 
     meta = {
-      homepage = http://www.serfdom.io/;
       description = "Serf is a service discovery and orchestration tool that is decentralized, highly available, and fault tolerant";
+      homepage = http://www.serfdom.io/;
+      license = licenses.mpl20;
       platforms = stdenv.lib.platforms.linux;
     };
   }
\ No newline at end of file
