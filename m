From: "Haemin Yoo" <haemin@zzz.pe.kr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix documentation typo
Date: Wed, 09 Oct 2019 10:46:29 +0000
Message-ID: <70850.patch.8fc5984e838d@nixpkgs.nixlore.dev>
In-Reply-To: <70850@nixpkgs.nixlore.dev>
References: <70850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70850/commits/8fc5984e838d75a0365e3f532cfe522fc16031ad
X-GitHub-Login: yoohaemin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/unix-odbc-drivers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/unix-odbc-drivers.nix b/nixos/modules/config/unix-odbc-drivers.nix
index 8dd811727389..abc12a627d6f 100644
--- a/nixos/modules/config/unix-odbc-drivers.nix
+++ b/nixos/modules/config/unix-odbc-drivers.nix
@@ -24,7 +24,7 @@ in {
         Specifies Unix ODBC drivers to be registered in
         <filename>/etc/odbcinst.ini</filename>.  You may also want to
         add <literal>pkgs.unixODBC</literal> to the system path to get
-        a command line client to connnect to ODBC databases.
+        a command line client to connect to ODBC databases.
       '';
     };
   };
