From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.daqp: 0.9.1 -> 0.12.1
Date: Wed, 16 Dec 2026 19:04:59 +0000
Message-ID: <603349.patch.d050c46fd3b2@nixpkgs.nixlore.dev>
In-Reply-To: <603349@nixpkgs.nixlore.dev>
References: <603349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603349/commits/d050c46fd3b2383b4ec558e33d12773d8db9a347
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216190459.Wv2jUU6hiyM6NKoHYc1kbMkdmGNlld3qxm87Mesahjw@z>

Diff: https://github.com/darnstrom/daqp/compare/v0.9.1...v0.12.1
---
 pkgs/development/python-modules/daqp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/daqp/default.nix b/pkgs/development/python-modules/daqp/default.nix
index 64400265384f..c7c80e479f84 100644
--- a/pkgs/development/python-modules/daqp/default.nix
+++ b/pkgs/development/python-modules/daqp/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "daqp";
-  version = "0.9.1";
+  version = "0.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darnstrom";
     repo = "daqp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ms+N/m33zqO0qgtQykOI++eCkDPf50qf8lbi+tO5ae0=";
+    hash = "sha256-a76FkkHW9XpVjRBmHVGiuVRRUUUCoXl3e29dScAR+7I=";
   };
 
   # Don't try to `rmtree` to "Cleanup C-source"
