From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] sheepdog: Remove nativeBuildInputs
Date: Mon, 02 Oct 2017 16:34:17 +0000
Message-ID: <30025.patch.873d59cce5a4@nixpkgs.nixlore.dev>
In-Reply-To: <30025@nixpkgs.nixlore.dev>
References: <30025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30025/commits/873d59cce5a4272ceef7350e1e136d01ca745d53
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/sheepdog/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/filesystems/sheepdog/default.nix b/pkgs/tools/filesystems/sheepdog/default.nix
index d67795896ee8..ea748bf239bb 100644
--- a/pkgs/tools/filesystems/sheepdog/default.nix
+++ b/pkgs/tools/filesystems/sheepdog/default.nix
@@ -14,7 +14,6 @@ stdenv.mkDerivation rec {
     sha256 = "0c4f454d6185617f67e6ebe60c6735f481ea46460c84e2132a1c47090cf8b857";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ 
     liburcu
     corosync
