From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-posh: 33.4.1 -> 33.6.1
Date: Sun, 06 Dec 2026 10:16:55 +0000
Message-ID: <598272.patch.83b540448ded@nixpkgs.nixlore.dev>
In-Reply-To: <598272@nixpkgs.nixlore.dev>
References: <598272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598272/commits/83b540448deddade3599df7f2a5b64fa66bea546
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-posh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
index c504f6b82721..f2e576638dbb 100644
--- a/pkgs/by-name/oh/oh-my-posh/package.nix
+++ b/pkgs/by-name/oh/oh-my-posh/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "oh-my-posh";
-  version = "33.4.1";
+  version = "33.6.1";
 
   src = fetchFromGitHub {
     owner = "jandedobbeleer";
     repo = "oh-my-posh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xWloizNdR+1ddrRjrRzWP/0PQ7r2rMHejEBAzk+Z1U8=";
+    hash = "sha256-AbAoSu8fJznzfXB+MiorU9HjGuqQ1lvPGQBZnAS4ifo=";
   };
 
-  vendorHash = "sha256-Oq5S3zlhryG22dM03ymEtammorrdg+TGNcml2/21OEY=";
+  vendorHash = "sha256-9gVCquuGoX6W/1hEnNZHnstScwRolm4JvFwW2/JNBVs=";
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
