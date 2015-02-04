From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bundix: fix checksum
Date: Wed, 04 Feb 2015 16:45:05 +0000
Message-ID: <6146.patch.35f1d4459b91@nixpkgs.nixlore.dev>
In-Reply-To: <6146@nixpkgs.nixlore.dev>
References: <6146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6146/commits/35f1d4459b91c4c763ebbcaab1abefe2d4223cd9
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/bundix/gemset.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/bundix/gemset.nix b/pkgs/development/interpreters/ruby/bundix/gemset.nix
index a2c633f903c0..a3e732c68e12 100644
--- a/pkgs/development/interpreters/ruby/bundix/gemset.nix
+++ b/pkgs/development/interpreters/ruby/bundix/gemset.nix
@@ -6,7 +6,7 @@
       url = "https://github.com/cstrahan/bundix.git";
       rev = "5df25b11b5b86e636754d54c2a8859c7c6ec78c7";
       fetchSubmodules = false;
-      sha256 = "0334jsavpzkikcs7wrx7a3r0ilvr5vsnqd34lhc58b8cgvgll47p";
+      sha256 = "1iqx12y777v8gszggj25x0xcf6lzllx58lmv53x6zy3jmvfh4siv";
     };
     dependencies = [
       "thor"
