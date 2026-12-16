From: "pmdlang" <thuong@pmdlang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pmd-lang: init at 1.0.28
Date: Wed, 16 Dec 2026 10:08:02 +0000
Message-ID: <603133.patch.ae187fbb6893@nixpkgs.nixlore.dev>
In-Reply-To: <603133@nixpkgs.nixlore.dev>
References: <603133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603133/commits/ae187fbb68931789cfea2798e527b5c8bf04e688
X-GitHub-Login: pmdlang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216100802.JhUvKOIzRgI0AvrGeHROPkdbF0vk-MWlVgkc9DVy_tQ@z>

Add structured attributes to pmd-lang package.
---
 pkgs/by-name/pm/pmd-lang/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pm/pmd-lang/package.nix b/pkgs/by-name/pm/pmd-lang/package.nix
index f3541a0569cb..91f62de0a26d 100644
--- a/pkgs/by-name/pm/pmd-lang/package.nix
+++ b/pkgs/by-name/pm/pmd-lang/package.nix
@@ -9,6 +9,8 @@ rustPlatform.buildRustPackage rec {
   pname = "pmd-lang";
   version = "1.0.28";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "PMD-Lang";
     repo = "pmd";
