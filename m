From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] metaphone: add self as maintainer
Date: Wed, 17 May 2017 21:12:25 +0000
Message-ID: <25868.patch.7268e8a1374b@nixpkgs.nixlore.dev>
In-Reply-To: <25868@nixpkgs.nixlore.dev>
References: <25868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25868/commits/7268e8a1374be3063fca8f36f9e01472c26553f4
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                   | 1 +
 pkgs/development/python-modules/metaphone/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index af91ea5be243..4d5a3b123577 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -451,6 +451,7 @@
   rht = "rht <rhtbot@protonmail.com>";
   rick68 = "Wei-Ming Yang <rick68@gmail.com>";
   rickynils = "Rickard Nilsson <rickynils@gmail.com>";
+  ris = "Robert Scott <code@humanleg.org.uk>";
   rlupton20 = "Richard Lupton <richard.lupton@gmail.com>";
   rnhmjoj = "Michele Guerini Rocco <micheleguerinirocco@me.com>";
   rob = "Rob Vermaas <rob.vermaas@gmail.com>";
diff --git a/pkgs/development/python-modules/metaphone/default.nix b/pkgs/development/python-modules/metaphone/default.nix
index 61014fd1da27..b72789369f26 100644
--- a/pkgs/development/python-modules/metaphone/default.nix
+++ b/pkgs/development/python-modules/metaphone/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     homepage = https://github.com/oubiwann/metaphone;
     description = "A Python implementation of the metaphone and double metaphone algorithms";
     license = licenses.bsd3;
+    maintainers = with maintainers; [ ris ];
   };
 }
