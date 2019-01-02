From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.pytado: comment on missing tag
Date: Wed, 02 Jan 2019 11:37:15 +0000
Message-ID: <53191.patch.3c7bc0e95b0c@nixpkgs.nixlore.dev>
In-Reply-To: <53191@nixpkgs.nixlore.dev>
References: <53191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53191/commits/3c7bc0e95b0c20906f04085dd683008722c9fb3f
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytado/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pytado/default.nix b/pkgs/development/python-modules/pytado/default.nix
index 2e597f01e882..a1c70b4c2052 100644
--- a/pkgs/development/python-modules/pytado/default.nix
+++ b/pkgs/development/python-modules/pytado/default.nix
@@ -7,6 +7,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "wmalgadey";
     repo = pname;
+    # Upstream hasn't tagged this release yet. This commit fixes the build.
     rev = "79a5dfdf75cd9a3e1a1ee8a8ff0d08923aebda7b";
     sha256 = "14xdfw4913g4j4h576hjbigm7fiw8k0dc8s98gh2ag9xrc2ifgr0";
   };
