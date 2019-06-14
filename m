From: "Marek Mahut" <marek.mahut@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] zabbix: ecaping homepage and adding myself as a maintainer
Date: Fri, 14 Jun 2019 15:16:17 +0000
Message-ID: <63130.patch.1a1c14dba8db@nixpkgs.nixlore.dev>
In-Reply-To: <63130@nixpkgs.nixlore.dev>
References: <63130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63130/commits/1a1c14dba8db887447f4a39385b27e81179f10b9
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/2.0.nix     | 10 +++++-----
 pkgs/servers/monitoring/zabbix/2.2.nix     | 12 ++++++------
 pkgs/servers/monitoring/zabbix/3.4.nix     |  8 ++++----
 pkgs/servers/monitoring/zabbix/default.nix | 12 ++++++------
 4 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/2.0.nix b/pkgs/servers/monitoring/zabbix/2.0.nix
index 4328349276e6..2047ef7b5e10 100644
--- a/pkgs/servers/monitoring/zabbix/2.0.nix
+++ b/pkgs/servers/monitoring/zabbix/2.0.nix
@@ -65,9 +65,9 @@ in
     meta = {
       inherit branch;
       description = "An enterprise-class open source distributed monitoring solution";
-      homepage = https://www.zabbix.com/;
+      homepage = "https://www.zabbix.com/";
       license = "GPL";
-      maintainers = [ stdenv.lib.maintainers.eelco ];
+      maintainers = [ stdenv.lib.maintainers.eelco stdenv.lib.maintainers.mmahut ];
       platforms = stdenv.lib.platforms.linux;
     };
   };
@@ -82,9 +82,9 @@ in
     meta = with stdenv.lib; {
       inherit branch;
       description = "An enterprise-class open source distributed monitoring solution (client-side agent)";
-      homepage = https://www.zabbix.com/;
+      homepage = "https://www.zabbix.com/";
       license = licenses.gpl2;
-      maintainers = [ maintainers.eelco ];
+      maintainers = [ maintainers.eelco maintainers.mmahut ];
       platforms = platforms.linux;
     };
   };
@@ -111,7 +111,7 @@ in
       description = "An enterprise-class open source distributed monitoring solution (client-server proxy)";
       homepage = https://www.zabbix.com/;
       license = licenses.gpl2;
-      maintainers = [ maintainers.eelco ];
+      maintainers = [ maintainers.eelco maintainers.mmahut ];
       platforms = platforms.linux;
     };
   };
diff --git a/pkgs/servers/monitoring/zabbix/2.2.nix b/pkgs/servers/monitoring/zabbix/2.2.nix
index 60ee93c828ac..0c4c7c9f1015 100644
--- a/pkgs/servers/monitoring/zabbix/2.2.nix
+++ b/pkgs/servers/monitoring/zabbix/2.2.nix
@@ -77,9 +77,9 @@ in
     meta = {
       inherit branch;
       description = "An enterprise-class open source distributed monitoring solution";
-      homepage = https://www.zabbix.com/;
+      homepage = "https://www.zabbix.com/";
       license = "GPL";
-      maintainers = [ stdenv.lib.maintainers.eelco ];
+      maintainers = [ stdenv.lib.maintainers.eelco stdenv.lib.maintainers.mmahut ];
       platforms = stdenv.lib.platforms.linux;
     };
   };
@@ -94,9 +94,9 @@ in
     meta = with stdenv.lib; {
       inherit branch;
       description = "An enterprise-class open source distributed monitoring solution (client-side agent)";
-      homepage = https://www.zabbix.com/;
+      homepage = "https://www.zabbix.com/";
       license = licenses.gpl2;
-      maintainers = [ maintainers.eelco ];
+      maintainers = [ maintainers.eelco maintainers.mmahut ];
       platforms = platforms.linux;
     };
   };
@@ -121,9 +121,9 @@ in
     meta = with stdenv.lib; {
       inherit branch;
       description = "An enterprise-class open source distributed monitoring solution (client-server proxy)";
-      homepage = https://www.zabbix.com/;
+      homepage = "https://www.zabbix.com/";
       license = licenses.gpl2;
-      maintainers = [ maintainers.eelco ];
+      maintainers = [ maintainers.eelco maintainers.mmahut ];
       platforms = platforms.linux;
     };
   };
diff --git a/pkgs/servers/monitoring/zabbix/3.4.nix b/pkgs/servers/monitoring/zabbix/3.4.nix
index 335576f38096..952c46fafb67 100644
--- a/pkgs/servers/monitoring/zabbix/3.4.nix
+++ b/pkgs/servers/monitoring/zabbix/3.4.nix
@@ -30,9 +30,9 @@ in
     meta = with stdenv.lib; {
       inherit branch;
       description = "An enterprise-class open source distributed monitoring solution (client-side agent)";
-      homepage = https://www.zabbix.com/;
+      homepage = "https://www.zabbix.com/";
       license = licenses.gpl2;
-      maintainers = [ maintainers.eelco ];
+      maintainers = [ maintainers.eelco maintainers.mmahut ];
       platforms = platforms.linux;
     };
   };
@@ -59,9 +59,9 @@ in
     meta = with stdenv.lib; {
       inherit branch;
       description = "An enterprise-class open source distributed monitoring solution (client-server proxy)";
-      homepage = https://www.zabbix.com/;
+      homepage = "https://www.zabbix.com/";
       license = licenses.gpl2;
-      maintainers = [ maintainers.eelco ];
+      maintainers = [ maintainers.eelco maintainers.mmahut ];
       platforms = platforms.linux;
     };
   };
diff --git a/pkgs/servers/monitoring/zabbix/default.nix b/pkgs/servers/monitoring/zabbix/default.nix
index beb4283d9e9a..289111e84186 100644
--- a/pkgs/servers/monitoring/zabbix/default.nix
+++ b/pkgs/servers/monitoring/zabbix/default.nix
@@ -49,9 +49,9 @@ in
 
     meta = {
       description = "An enterprise-class open source distributed monitoring solution";
-      homepage = https://www.zabbix.com/;
+      homepage = "https://www.zabbix.com/";
       license = "GPL";
-      maintainers = [ stdenv.lib.maintainers.eelco ];
+      maintainers = [ stdenv.lib.maintainers.eelco stdenv.lib.maintainers.mmahut ];
       platforms = stdenv.lib.platforms.linux;
     };
   };
@@ -65,9 +65,9 @@ in
 
     meta = with stdenv.lib; {
       description = "An enterprise-class open source distributed monitoring solution (client-side agent)";
-      homepage = https://www.zabbix.com/;
+      homepage = "https://www.zabbix.com/";
       license = licenses.gpl2;
-      maintainers = [ maintainers.eelco ];
+      maintainers = [ maintainers.eelco maintainers.mmahut ];
       platforms = platforms.linux;
     };
   };
@@ -91,9 +91,9 @@ in
 
     meta = with stdenv.lib; {
       description = "An enterprise-class open source distributed monitoring solution (client-server proxy)";
-      homepage = https://www.zabbix.com/;
+      homepage = "https://www.zabbix.com/";
       license = licenses.gpl2;
-      maintainers = [ maintainers.eelco ];
+      maintainers = [ maintainers.eelco maintainers.mmahut ];
       platforms = platforms.linux;
     };
   };
