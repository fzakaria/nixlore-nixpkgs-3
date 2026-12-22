From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fish: enable `__structuredAttrs`
Date: Tue, 22 Dec 2026 06:28:00 +0000
Message-ID: <605871.patch.1a9027b538b1@nixpkgs.nixlore.dev>
In-Reply-To: <605871@nixpkgs.nixlore.dev>
References: <605871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605871/commits/1a9027b538b15ab0b845eb523fa2fa3bfd34e747
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222062800.ujIEWHEX3jedBQ8NRICQQn9bSoae2ynjfJPwr133bYo@z>

---
 pkgs/by-name/fi/fish/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 4e9859676c1c..eeb4f27c7b59 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -151,6 +151,7 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fish";
   version = "4.10.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fish-shell";
