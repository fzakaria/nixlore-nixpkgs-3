From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger2beancount: 2.7 -> 2.8
Date: Tue, 15 Dec 2026 17:06:19 +0000
Message-ID: <602858.patch.957266de09df@nixpkgs.nixlore.dev>
In-Reply-To: <602858@nixpkgs.nixlore.dev>
References: <602858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602858/commits/957266de09df4f44194e446f5838b681b5cf83ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/ledger2beancount/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/ledger2beancount/package.nix b/pkgs/by-name/le/ledger2beancount/package.nix
index ce45aebedf5a..76e480bc0622 100644
--- a/pkgs/by-name/le/ledger2beancount/package.nix
+++ b/pkgs/by-name/le/ledger2beancount/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ledger2beancount";
-  version = "2.7";
+  version = "2.8";
 
   src = fetchFromGitHub {
     owner = "beancount";
     repo = "ledger2beancount";
     rev = finalAttrs.version;
-    sha256 = "sha256-2LIP3ljK1HMAwjk2ueIf9pFL+UUnGDgx9GYNtRztdFY=";
+    sha256 = "sha256-5B9bn93eINQgm5R1lNVv9EiXHlbZGQiNRIzXxS6t5j0=";
   };
 
   dontBuild = true;
