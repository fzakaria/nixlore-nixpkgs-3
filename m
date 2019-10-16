From: "Marco Maggesi" <1809783+maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] elpi: 1.6.0 -> 1.7.0
Date: Wed, 16 Oct 2019 03:00:55 +0000
Message-ID: <71214.patch.46b2ba1ee507@nixpkgs.nixlore.dev>
In-Reply-To: <71214@nixpkgs.nixlore.dev>
References: <71214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71214/commits/46b2ba1ee5077ff5a26687ddf279b46d6cbf266c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c70d7fa7603c7c4ea64211dd2be5995a55310245)
---
 pkgs/development/ocaml-modules/elpi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
index 2542b5dd9138..b69a4900f6f1 100644
--- a/pkgs/development/ocaml-modules/elpi/default.nix
+++ b/pkgs/development/ocaml-modules/elpi/default.nix
@@ -4,13 +4,13 @@
 
 buildDunePackage rec {
   pname = "elpi";
-  version = "1.6.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "LPCIC";
     repo = "elpi";
     rev = "v${version}";
-    sha256 = "0740a9bg33g7r3injpalmn2jd0h586481vrrkdw46nsaspwcjhza";
+    sha256 = "1q6s3x4gba0hdymlgj4rf1bny4v7ac4jj7q134cwd3sxiwqcyhww";
   };
 
   minimumOCamlVersion = "4.04";
