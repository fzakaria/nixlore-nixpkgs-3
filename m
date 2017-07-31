From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pkgs: Fixing some links that were wrongfully unquoted in the previous commit
Date: Mon, 31 Jul 2017 19:08:02 +0000
Message-ID: <27809.patch.96df1670b290@nixpkgs.nixlore.dev>
In-Reply-To: <27809@nixpkgs.nixlore.dev>
References: <27809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27809/commits/96df1670b290f3e88fb7e958795db994a47d7ef2
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss_wrapper/default.nix    | 2 +-
 pkgs/development/libraries/resolv_wrapper/default.nix | 2 +-
 pkgs/development/libraries/socket_wrapper/default.nix | 2 +-
 pkgs/development/libraries/uid_wrapper/default.nix    | 2 +-
 pkgs/tools/security/vulnix/requirements.nix           | 2 --
 pkgs/tools/system/fio/default.nix                     | 2 +-
 6 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/nss_wrapper/default.nix b/pkgs/development/libraries/nss_wrapper/default.nix
index fdbcc52da3d4..ad2634c7549f 100644
--- a/pkgs/development/libraries/nss_wrapper/default.nix
+++ b/pkgs/development/libraries/nss_wrapper/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A wrapper for the user, group and hosts NSS API";
-    homepage = https://git.samba.org/?p=nss_wrapper.git;a=summary;
+    homepage = "https://git.samba.org/?p=nss_wrapper.git;a=summary;"
     license = licenses.bsd3;
     maintainers = with maintainers; [ wkennington ];
     platforms = platforms.all;
diff --git a/pkgs/development/libraries/resolv_wrapper/default.nix b/pkgs/development/libraries/resolv_wrapper/default.nix
index f9effb428e55..90586e8e435b 100644
--- a/pkgs/development/libraries/resolv_wrapper/default.nix
+++ b/pkgs/development/libraries/resolv_wrapper/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A wrapper for the user, group and hosts NSS API";
-    homepage = https://git.samba.org/?p=uid_wrapper.git;a=summary;
+    homepage = "https://git.samba.org/?p=uid_wrapper.git;a=summary;"
     license = licenses.bsd3;
     maintainers = with maintainers; [ wkennington ];
     platforms = platforms.all;
diff --git a/pkgs/development/libraries/socket_wrapper/default.nix b/pkgs/development/libraries/socket_wrapper/default.nix
index f3bde30e8b8e..82e22275ebac 100644
--- a/pkgs/development/libraries/socket_wrapper/default.nix
+++ b/pkgs/development/libraries/socket_wrapper/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A library passing all socket communications through unix sockets";
-    homepage = https://git.samba.org/?p=socket_wrapper.git;a=summary;
+    homepage = "https://git.samba.org/?p=socket_wrapper.git;a=summary;"
     license = licenses.bsd3;
     maintainers = with maintainers; [ wkennington ];
     platforms = platforms.all;
diff --git a/pkgs/development/libraries/uid_wrapper/default.nix b/pkgs/development/libraries/uid_wrapper/default.nix
index 2973bfca7867..957f11f7bc2b 100644
--- a/pkgs/development/libraries/uid_wrapper/default.nix
+++ b/pkgs/development/libraries/uid_wrapper/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A wrapper for the user, group and hosts NSS API";
-    homepage = https://git.samba.org/?p=uid_wrapper.git;a=summary;
+    homepage = "https://git.samba.org/?p=uid_wrapper.git;a=summary;"
     license = licenses.bsd3;
     maintainers = with maintainers; [ wkennington ];
     platforms = platforms.all;
diff --git a/pkgs/tools/security/vulnix/requirements.nix b/pkgs/tools/security/vulnix/requirements.nix
index e366137387bd..ef33c289d137 100644
--- a/pkgs/tools/security/vulnix/requirements.nix
+++ b/pkgs/tools/security/vulnix/requirements.nix
@@ -22,7 +22,6 @@ rec {
     ]);
 
     meta = with stdenv.lib; {
-      homepage = ;
       license = licenses.zpt21;
       description = "Zope Object Database: object database and persistence";
     };
@@ -41,7 +40,6 @@ rec {
       mock
     ];
     meta = with stdenv.lib; {
-      homepage = ;
       license = licenses.zpt21;
       description = "Transaction management for Python";
     };
diff --git a/pkgs/tools/system/fio/default.nix b/pkgs/tools/system/fio/default.nix
index 84dcb27c944e..7dec799a5be6 100644
--- a/pkgs/tools/system/fio/default.nix
+++ b/pkgs/tools/system/fio/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    homepage = http://git.kernel.dk/?p=fio.git;a=summary;
+    homepage = "http://git.kernel.dk/?p=fio.git;a=summary;"
     description = "Flexible IO Tester - an IO benchmark tool";
     license = licenses.gpl2;
     platforms = platforms.unix;
