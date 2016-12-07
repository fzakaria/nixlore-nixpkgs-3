From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paper-icon-theme: 2016-06-08 -> 2016-11-05
Date: Wed, 07 Dec 2016 19:31:06 +0000
Message-ID: <20983.patch.1494ede691aa@nixpkgs.nixlore.dev>
In-Reply-To: <20983@nixpkgs.nixlore.dev>
References: <20983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20983/commits/1494ede691aaccdd9c26ecee1440e43c2966ea6a
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/paper-icon-theme/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/icons/paper-icon-theme/default.nix b/pkgs/data/icons/paper-icon-theme/default.nix
index 4baaca194bf3..13adb7efaafc 100644
--- a/pkgs/data/icons/paper-icon-theme/default.nix
+++ b/pkgs/data/icons/paper-icon-theme/default.nix
@@ -3,13 +3,13 @@
 stdenv.mkDerivation rec {
   name = "${package-name}-${version}";
   package-name = "paper-icon-theme";
-  version = "2016-06-08";
+  version = "2016-11-05";
 
   src = fetchFromGitHub {
     owner = "snwh";
     repo = package-name;
-    rev = "6aa0a2c8d802199d0a9f71579f136bd6476d5d8e";
-    sha256 = "07ak1lnvd0gwaclkcvccjbxikh701vfi07gmjp4zcqi6b5crl7f5";
+    rev = "2a1f25a47fe8fb92e9d4db5537bbddb539586602";
+    sha256 = "0v956wrfraaj5qznz86q7s3zi55xd3gxmg7pzcfsw2ghgfv13swd";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
