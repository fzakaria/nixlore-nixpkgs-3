From: "Leo Vasanko" <git@vasanko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tracerite: 2.3.1 -> 2.6.5
Date: Mon, 28 Dec 2026 04:31:43 +0000
Message-ID: <608347.patch.520ee48cf7f5@nixpkgs.nixlore.dev>
In-Reply-To: <608347@nixpkgs.nixlore.dev>
References: <608347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608347/commits/520ee48cf7f5f0aea98ee2adb45c824034b1ecd6
X-GitHub-Login: LeoVasanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sanic-org/tracerite/releases/tag/v2.6.5
---
 pkgs/development/python-modules/tracerite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tracerite/default.nix b/pkgs/development/python-modules/tracerite/default.nix
index 0292b7e41a7e..e7e2ac090751 100644
--- a/pkgs/development/python-modules/tracerite/default.nix
+++ b/pkgs/development/python-modules/tracerite/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "tracerite";
-  version = "2.3.1";
+  version = "2.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sanic-org";
     repo = "tracerite";
     tag = "v${version}";
-    hash = "sha256-UXIQc5rXVaZuZj5xu2X9H38vKWAM+AoKrKfudovUhwA=";
+    hash = "sha256-4vLy6A2ZH4R1g11K56Ts8BbFU4yiqxqABrgN0xHz8vk=";
   };
 
   build-system = [
