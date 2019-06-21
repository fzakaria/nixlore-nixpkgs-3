From: =?utf-8?q?Chris_W=C3=B6gi?= <789@c-w.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Delete Elixir v1.4.nix
Date: Fri, 21 Jun 2019 09:11:55 +0000
Message-ID: <63606.patch.85bfec90aab2@nixpkgs.nixlore.dev>
In-Reply-To: <63606@nixpkgs.nixlore.dev>
References: <63606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63606/commits/85bfec90aab268d28b698a10715b40103f0c9add
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/1.4.nix | 7 -------
 1 file changed, 7 deletions(-)
 delete mode 100644 pkgs/development/interpreters/elixir/1.4.nix

diff --git a/pkgs/development/interpreters/elixir/1.4.nix b/pkgs/development/interpreters/elixir/1.4.nix
deleted file mode 100644
index 9ddd9062acd9..000000000000
--- a/pkgs/development/interpreters/elixir/1.4.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ mkDerivation }:
-
-mkDerivation rec {
-  version = "1.4.5";
-  sha256 = "18ivcxmh5bak13k3rjy7jjzin57rgb2nffhwnqb2wl7bpi8mrarw";
-  minimumOTPVersion = "18";
-}
