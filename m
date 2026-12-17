From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trino: 0.340.0 -> 0.341.0
Date: Thu, 17 Dec 2026 12:37:00 +0000
Message-ID: <603721.patch.96144e5276f7@nixpkgs.nixlore.dev>
In-Reply-To: <603721@nixpkgs.nixlore.dev>
References: <603721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603721/commits/96144e5276f71c470943cc480083b8e3e8d9971a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trino/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trino/default.nix b/pkgs/development/python-modules/trino/default.nix
index 9479030df951..a87cae04f1c9 100644
--- a/pkgs/development/python-modules/trino/default.nix
+++ b/pkgs/development/python-modules/trino/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "trino";
-  version = "0.340.0";
+  version = "0.341.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "trino-python-client";
     owner = "trinodb";
     tag = version;
-    hash = "sha256-aAxLy83xf4ZDpE7JmpgtWOnfzdHQ+MTUx/4VNYC6Am4=";
+    hash = "sha256-IG8B2oD9PCXzmVhuI4kSM9XAsxtURVYPAkGqHhTCjLI=";
   };
 
   build-system = [ setuptools ];
