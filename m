From: "hiberno (Christian Lask)" <christian@hiberno.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-pass: 1.5.0 -> 1.5.1
Date: Sun, 10 Sep 2017 08:36:15 +0000
Message-ID: <29176.patch.003833f1ce59@nixpkgs.nixlore.dev>
In-Reply-To: <29176@nixpkgs.nixlore.dev>
References: <29176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29176/commits/003833f1ce59207a082714ba88ccaa950a927138
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pass/rofi-pass.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/pass/rofi-pass.nix b/pkgs/tools/security/pass/rofi-pass.nix
index 2f3fab6de816..44bc40d95914 100644
--- a/pkgs/tools/security/pass/rofi-pass.nix
+++ b/pkgs/tools/security/pass/rofi-pass.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   name = "rofi-pass-${version}";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "carnager";
     repo = "rofi-pass";
     rev = version;
-    sha256 = "08chbn966140p3gmgalkhhm01ym64fvb6d2w5mbwpyl0986m89ba";
+    sha256 = "1qv1yphfy2zmiibc92kq1m0k8plal5wcb6jymc3ks2wrl4v98iy4";
   };
 
   buildInputs = [ makeWrapper ];
