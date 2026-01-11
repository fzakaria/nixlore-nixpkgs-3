From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] rustls-ffi: drop unused apacheHttpd argument
Date: Sun, 11 Jan 2026 05:18:36 +0000
Message-ID: <478929.patch.4d245bf1d968@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/4d245bf1d9688b9aa1ff231bbe904db307129deb
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustls-ffi/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustls-ffi/package.nix b/pkgs/by-name/ru/rustls-ffi/package.nix
index 5bf90b2d012f..d8f92c8c622f 100644
--- a/pkgs/by-name/ru/rustls-ffi/package.nix
+++ b/pkgs/by-name/ru/rustls-ffi/package.nix
@@ -10,7 +10,6 @@
   cacert,
   libiconv,
   curl,
-  apacheHttpd,
   testers,
 }:
 
