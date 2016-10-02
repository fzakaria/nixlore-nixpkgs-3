From: "Ignat Loskutov" <loskutov@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zsh-syntax-highlighting: add a comment about the configuration option
Date: Sun, 02 Oct 2016 22:15:30 +0000
Message-ID: <19179.patch.09a6b785a6ea@nixpkgs.nixlore.dev>
In-Reply-To: <19179@nixpkgs.nixlore.dev>
References: <19179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19179/commits/09a6b785a6eaf610f44f8cfae41ffc41ab28ec72
X-GitHub-Login: loskutov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh-syntax-highlighting/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/shells/zsh-syntax-highlighting/default.nix b/pkgs/shells/zsh-syntax-highlighting/default.nix
index 23a2377d581d..301ad13fa738 100644
--- a/pkgs/shells/zsh-syntax-highlighting/default.nix
+++ b/pkgs/shells/zsh-syntax-highlighting/default.nix
@@ -1,5 +1,7 @@
 { stdenv, fetchurl, zsh }:
 
+# To make use of this derivation, use the `programs.zsh.enableSyntaxHighlighting` option
+
 let
 
   pkgName = "zsh-syntax-highlighting";
