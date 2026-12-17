From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-gopass: 1.17.6 -> 1.17.8
Date: Thu, 17 Dec 2026 14:27:40 +0000
Message-ID: <603786.patch.b7219f87c952@nixpkgs.nixlore.dev>
In-Reply-To: <603786@nixpkgs.nixlore.dev>
References: <603786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603786/commits/b7219f87c95256619df554de3fb5580eacc1936f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-gopass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-gopass/package.nix b/pkgs/by-name/gi/git-credential-gopass/package.nix
index b3cc43d8f2a9..455c1d64d754 100644
--- a/pkgs/by-name/gi/git-credential-gopass/package.nix
+++ b/pkgs/by-name/gi/git-credential-gopass/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-credential-gopass";
-  version = "1.17.6";
+  version = "1.17.8";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "git-credential-gopass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iWWpYP11wLfrUTe/zC7NgdYUL/YL4eZLkw9Xm097ybk=";
+    hash = "sha256-EQ12XKdo43CGFFgvrN1vl6GYY06NdzZNnZtcOc1aFFk=";
   };
 
-  vendorHash = "sha256-tLU6fGBX+7L3nAot0PTT9GkCIfCW4+zgye7YMatlhNA=";
+  vendorHash = "sha256-XMWeTf4AjlTQT6H5CimurUKqL2fFtj7wi9TmqyxT5gc=";
 
   subPackages = [ "." ];
 
