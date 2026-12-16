From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-smarttub: 0.0.48 -> 0.0.51
Date: Wed, 16 Dec 2026 22:26:16 +0000
Message-ID: <603431.patch.2c7de94adacd@nixpkgs.nixlore.dev>
In-Reply-To: <603431@nixpkgs.nixlore.dev>
References: <603431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603431/commits/2c7de94adacdb678c47a750bcfeb9c892039fbbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-smarttub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-smarttub/default.nix b/pkgs/development/python-modules/python-smarttub/default.nix
index f705b32a1940..cf3cbd1b627f 100644
--- a/pkgs/development/python-modules/python-smarttub/default.nix
+++ b/pkgs/development/python-modules/python-smarttub/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-smarttub";
-  version = "0.0.48";
+  version = "0.0.51";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mdz";
     repo = "python-smarttub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+iaRZO4jPpVnE8Tj8SwjMUXS3xB7vd/ztRYNE2B48Ro=";
+    hash = "sha256-/g6uiVd6HgJuJQhBchEFY61Ymcg+MqLxTlTTUIonV4E=";
   };
 
   build-system = [
