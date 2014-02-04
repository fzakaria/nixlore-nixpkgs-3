From: "Matthew Sackman" <matthew@rabbitmq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Oops.
Date: Tue, 04 Feb 2014 14:23:45 +0000
Message-ID: <1672.patch.47e2db8a8bb7@nixpkgs.nixlore.dev>
In-Reply-To: <1672@nixpkgs.nixlore.dev>
References: <1672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1672/commits/47e2db8a8bb74db2351a4cbf48285fd8d73f2838
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/serfdom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/serfdom/default.nix b/pkgs/servers/serfdom/default.nix
index 425c49a36449..a60e91166253 100644
--- a/pkgs/servers/serfdom/default.nix
+++ b/pkgs/servers/serfdom/default.nix
@@ -101,7 +101,7 @@ in
     meta = {
       description = "Serf is a service discovery and orchestration tool that is decentralized, highly available, and fault tolerant";
       homepage = http://www.serfdom.io/;
-      license = licenses.mpl20;
+      license = stdenv.lib.licenses.mpl20;
       platforms = stdenv.lib.platforms.linux;
     };
   }
\ No newline at end of file
