From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add matejc as maintainer
Date: Sat, 22 Feb 2014 16:15:24 +0000
Message-ID: <1807.patch.6c72d1ae6f1e@nixpkgs.nixlore.dev>
In-Reply-To: <1807@nixpkgs.nixlore.dev>
References: <1807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1807/commits/6c72d1ae6f1e3c720d1fbc33249cf0d6da81cb45
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e9c7668c151d..b599279d8846 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8541,6 +8541,7 @@ pythonPackages = modules // import ./python-packages-generated.nix {
       homepage = https://github.com/asciimoo/searx;
       description = "A privacy-respecting, hackable metasearch engine.";
       license = stdenv.lib.licenses.agpl3Plus;
+      maintainers = [ stdenv.lib.maintainers.matejc ];
     };
   };
 
@@ -8558,6 +8559,7 @@ pythonPackages = modules // import ./python-packages-generated.nix {
       description = "GRequests allows you to use Requests with Gevent to make asyncronous HTTP Requests easily.";
       homepage = https://github.com/kennethreitz/grequests;
       license = "bsd";
+      maintainers = [ stdenv.lib.maintainers.matejc ];
     };
   };
 
@@ -8575,6 +8577,7 @@ pythonPackages = modules // import ./python-packages-generated.nix {
       description = "Adds i18n/l10n support to Flask applications";
       homepage = https://github.com/mitsuhiko/flask-babel;
       license = "bsd";
+      maintainers = [ stdenv.lib.maintainers.matejc ];
     };
   };
 
@@ -8590,6 +8593,7 @@ pythonPackages = modules // import ./python-packages-generated.nix {
       description = "implements a lazy string for python useful for use with gettext";
       homepage = https://github.com/mitsuhiko/speaklater;
       license = "bsd";
+      maintainers = [ stdenv.lib.maintainers.matejc ];
     };
   };
 
