From: "Kier Davis" <kierdavis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boinc service: use <link> instead of <ulink>
Date: Wed, 07 Dec 2016 10:49:45 +0000
Message-ID: <20971.patch.2606994cc6cb@nixpkgs.nixlore.dev>
In-Reply-To: <20971@nixpkgs.nixlore.dev>
References: <20971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20971/commits/2606994cc6cbf2392dcb556873c03d01658637c1
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/computing/boinc/client.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/computing/boinc/client.nix b/nixos/modules/services/computing/boinc/client.nix
index 5e73638913de..91bd463732de 100644
--- a/nixos/modules/services/computing/boinc/client.nix
+++ b/nixos/modules/services/computing/boinc/client.nix
@@ -48,7 +48,7 @@ in
           only the hosts listed in <varname>dataDir</varname>/remote_hosts.cfg will be allowed to
           connect.
 
-          See also: <ulink url="http://boinc.berkeley.edu/wiki/Controlling_BOINC_remotely#Remote_access"/>
+          See also: <link xlink:href="http://boinc.berkeley.edu/wiki/Controlling_BOINC_remotely#Remote_access"/>
         '';
       };
     };
