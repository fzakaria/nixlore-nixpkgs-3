From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] sheepdog: Fix syntax error
Date: Mon, 02 Oct 2017 16:34:14 +0000
Message-ID: <30025.patch.d9a03b60f7ad@nixpkgs.nixlore.dev>
In-Reply-To: <30025@nixpkgs.nixlore.dev>
References: <30025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30025/commits/d9a03b60f7adea9eb32f231a9186aae9585ec6b0
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/sheepdog/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/sheepdog/default.nix b/pkgs/tools/filesystems/sheepdog/default.nix
index 445d60d63cd6..557644b7eea8 100644
--- a/pkgs/tools/filesystems/sheepdog/default.nix
+++ b/pkgs/tools/filesystems/sheepdog/default.nix
@@ -4,7 +4,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "v1.0.1"
+  version = "v1.0.1";
   name = "sheepdog-${version}";
 
   src = fetchFromGitHub {
