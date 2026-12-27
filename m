From: "Meghan Denny" <hello@nektro.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: fix formatting in README for previously malformed html
Date: Sun, 27 Dec 2026 07:02:02 +0000
Message-ID: <607939.patch.392788110236@nixpkgs.nixlore.dev>
In-Reply-To: <607939@nixpkgs.nixlore.dev>
References: <607939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607939/commits/392788110236b4cc306ad77a02f401d5e66e9d67
X-GitHub-Login: nektro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/sage/README.md b/pkgs/by-name/sa/sage/README.md
index c510ee29b601..e122e4e100e7 100644
--- a/pkgs/by-name/sa/sage/README.md
+++ b/pkgs/by-name/sa/sage/README.md
@@ -10,7 +10,7 @@ First you should find out which change to nixpkgs is at fault (if you don't alre
 
 If the build broke as a result of a package update, try those solutions in order:
 
-- search the [sage GitHub repo](https://github.com/sagemath/sage) for keywords like "Upgrade <package>". Maybe somebody has already proposed a patch that fixes the issue. You can then add a `fetchpatch` to `sage-src.nix`.
+- search the [sage GitHub repo](https://github.com/sagemath/sage) for keywords like "Upgrade \<package>". Maybe somebody has already proposed a patch that fixes the issue. You can then add a `fetchpatch` to `sage-src.nix`.
 
 - check if [gentoo](https://github.com/cschwan/sage-on-gentoo/tree/master/sci-mathematics/sage), [debian](https://salsa.debian.org/science-team/sagemath/tree/master/debian) or [arch linux](https://git.archlinux.org/svntogit/community.git/tree/trunk?h=packages/sagemath) already solved the problem. You can then again add a `fetchpatch` to `sage-src.nix`. If applicable you should also propose the patch upstream.
 
