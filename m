From: "Dirk-Willem van Gulik" <dirkx@webweaving.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] Fixing whitespace of (just the) redwax packages.
Date: Fri, 13 Dec 2019 20:50:44 +0000
Message-ID: <75620.patch.221dc9f3d7ce@nixpkgs.nixlore.dev>
In-Reply-To: <75620@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620/commits/221dc9f3d7cebf9e02752c63be56f8909ade1445
X-GitHub-Login: dirkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5ed91180808..20715dabce9f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14871,7 +14871,7 @@ in
     mod_csr = callPackage ../servers/http/apache-modules/mod_csr { };
     mod_ocsp = callPackage ../servers/http/apache-modules/mod_ocsp{ };
     mod_scep = callPackage ../servers/http/apache-modules/mod_scep { };
-    mod_pkcs12= callPackage ../servers/http/apache-modules/mod_pkcs12 { };
+    mod_pkcs12 = callPackage ../servers/http/apache-modules/mod_pkcs12 { };
     mod_spkac= callPackage ../servers/http/apache-modules/mod_spkac { };
     mod_timestamp = callPackage ../servers/http/apache-modules/mod_timestamp { };
 
@@ -15144,7 +15144,7 @@ in
   mod_scep = pkgs.apacheHttpdPackages.mod_scep;
   mod_spkac = pkgs.apacheHttpdPackages.mod_spkac;
   mod_pkcs12 = pkgs.apacheHttpdPackages.mod_pkcs12;
-  mod_timestamp= pkgs.apacheHttpdPackages.mod_timestamp;
+  mod_timestamp = pkgs.apacheHttpdPackages.mod_timestamp;
 
   inherit (callPackages ../servers/mpd { })
     mpd mpd-small mpdWithFeatures;
