From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.notifications-python-client: 13.0.0 -> 14.0.0
Date: Sat, 02 Jan 2027 14:11:07 +0000
Message-ID: <610635.patch.1213256a6776@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/1213256a677680c6ac189025d146da9439607e59
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alphagov/notifications-python-client/compare/13.0.0...14.0.0

Changelog: https://github.com/alphagov/notifications-python-client/blob/14.0.0/CHANGELOG.md
---
 .../python-modules/notifications-python-client/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/notifications-python-client/default.nix b/pkgs/development/python-modules/notifications-python-client/default.nix
index 1f06c0e73ec7..8c00d7f9f30e 100644
--- a/pkgs/development/python-modules/notifications-python-client/default.nix
+++ b/pkgs/development/python-modules/notifications-python-client/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "notifications-python-client";
-  version = "13.0.0";
+  version = "14.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alphagov";
     repo = "notifications-python-client";
     tag = finalAttrs.version;
-    hash = "sha256-LsYMiiZ5KQfxxxO7bcQPKrP7sDebGnkjy5MgjfpmNxs=";
+    hash = "sha256-V7kSuSrkWIgcgzR5L7OtJ6joe4FJS66f+Gszw0QOamE=";
   };
 
   postPatch = ''
