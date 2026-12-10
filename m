From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] openssl: 3.5 -> 4.1
Date: Thu, 10 Dec 2026 21:05:57 +0000
Message-ID: <600497.patch.e64716d231e6@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/e64716d231e6b5e5bbfa6f4f49c90f5cb4b8d994
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

overview: https://github.com/openssl/openssl/blob/openssl-4.1/NEWS.md
changelog: https://github.com/openssl/openssl/blob/openssl-4.1/CHANGES.md
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c844c14658ef..396d5ec6d8d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5772,7 +5772,7 @@ with pkgs;
     libressl_4_4
     ;
 
-  openssl = openssl_3_5;
+  openssl = openssl_4_1;
 
   inherit (callPackages ../development/libraries/openssl { })
     openssl_3_5
