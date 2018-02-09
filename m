From: "SJ Walters" <stephenwalters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pinentry: fix hash for patch
Date: Fri, 09 Feb 2018 20:44:42 +0000
Message-ID: <34780.patch.e0a0dfed6bf7@nixpkgs.nixlore.dev>
In-Reply-To: <34780@nixpkgs.nixlore.dev>
References: <34780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34780/commits/e0a0dfed6bf761c5a7b0dc8063324dc822d4daaf
X-GitHub-Login: sjwalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pinentry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index 2734e105c263..c9065ebcb028 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
        sha256 = "1w3y4brqp74hy3fbfxqnqp6jf985bd6667ivy1crz50r3z9zsy09";
   })(fetchpatch {
        url = https://anonscm.debian.org/cgit/pkg-gnupg/pinentry.git/plain/debian/patches/0007-gtk2-When-X11-input-grabbing-fails-try-again-over-0..patch;
-       sha256 = "046jy7k0n7fj74s5w1h6sq1ljg8y77i0xwi301kv53bhsp0xsirx";
+       sha256 = "15r1axby3fdlzz9wg5zx7miv7gqx2jy4immaw4xmmw5skiifnhfd";
   })];
 
   # configure cannot find moc on its own
