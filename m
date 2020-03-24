From: "Nicolas Savois" <nicolas.savois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sam-cli: update cookiecutter version to 1.7.0 since 1.6.0 doesn't exists anymore
Date: Tue, 24 Mar 2020 18:34:56 +0000
Message-ID: <83308.patch.e266c64453d8@nixpkgs.nixlore.dev>
In-Reply-To: <83308@nixpkgs.nixlore.dev>
References: <83308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83308/commits/e266c64453d81bb610f404761ec3588162710b94
X-GitHub-Login: savoisn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/aws-sam-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index 94ca01faef2c..a8e0b0b88027 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -15,7 +15,7 @@ let
       });
 
       cookiecutter = super.cookiecutter.overridePythonAttrs (oldAttrs: rec {
-        version = "1.6.0";
+        version = "1.7.0";
         src = oldAttrs.src.override {
           inherit version;
           sha256 = "0glsvaz8igi2wy1hsnhm9fkn6560vdvdixzvkq6dn20z3hpaa5hk";
