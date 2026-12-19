From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/5]_git-credential-gopass:_1.17.8_=E2=86=92_1.18.0?=
Date: Sat, 19 Dec 2026 10:07:40 +0000
Message-ID: <604593.patch.95b146f3b702@nixpkgs.nixlore.dev>
In-Reply-To: <604593@nixpkgs.nixlore.dev>
References: <604593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604593/commits/95b146f3b702c1a0e8438476d5cefa6f71c1b1a4
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-gopass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-gopass/package.nix b/pkgs/by-name/gi/git-credential-gopass/package.nix
index 455c1d64d754..6a8e197ac5db 100644
--- a/pkgs/by-name/gi/git-credential-gopass/package.nix
+++ b/pkgs/by-name/gi/git-credential-gopass/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-credential-gopass";
-  version = "1.17.8";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "git-credential-gopass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EQ12XKdo43CGFFgvrN1vl6GYY06NdzZNnZtcOc1aFFk=";
+    hash = "sha256-jEAt3EkScvcVus3kZaRsm7mMILKrRx1oh44emTx8mLw=";
   };
 
-  vendorHash = "sha256-XMWeTf4AjlTQT6H5CimurUKqL2fFtj7wi9TmqyxT5gc=";
+  vendorHash = "sha256-X6s7dzVUoC4oei/11ppRrhu6w5qGvR4eNQvOXNKQQmw=";
 
   subPackages = [ "." ];
 
