From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.whoisdomain: 2.20261218.2 -> 2.20261222.1
Date: Fri, 01 Jan 2027 23:12:20 +0000
Message-ID: <610349.patch.516f62dfa243@nixpkgs.nixlore.dev>
In-Reply-To: <610349@nixpkgs.nixlore.dev>
References: <610349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610349/commits/516f62dfa243364bde6a5837eb43d7154512d155
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mboot-github/WhoisDomain/compare/2.20261218.2...2.20261222.1

Changelog: https://github.com/mboot-github/WhoisDomain/releases/tag/2.20261222.1
---
 pkgs/development/python-modules/whoisdomain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whoisdomain/default.nix b/pkgs/development/python-modules/whoisdomain/default.nix
index a2e76b7ee7ee..bc89f401ced1 100644
--- a/pkgs/development/python-modules/whoisdomain/default.nix
+++ b/pkgs/development/python-modules/whoisdomain/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "whoisdomain";
-  version = "2.20261218.2";
+  version = "2.20261222.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mboot-github";
     repo = "WhoisDomain";
     tag = finalAttrs.version;
-    hash = "sha256-7ZjkmAhqp84RSCeqXI1xby8IybYLQbTqAJQg8fgCx34=";
+    hash = "sha256-kOLZkaIb8X93NT5mohRJbvXILIczCt3iinZsFpvHnAg=";
   };
 
   build-system = [ hatchling ];
