From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubash: 1.5.1 -> 1.5.7
Date: Fri, 04 Dec 2026 19:10:25 +0000
Message-ID: <597612.patch.9b7573912c43@nixpkgs.nixlore.dev>
In-Reply-To: <597612@nixpkgs.nixlore.dev>
References: <597612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597612/commits/9b7573912c4308198c6b8466f92dae815eb642e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubash/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rubash/package.nix b/pkgs/by-name/ru/rubash/package.nix
index df2b3ed40090..8e10af46a613 100644
--- a/pkgs/by-name/ru/rubash/package.nix
+++ b/pkgs/by-name/ru/rubash/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rubash";
-  version = "1.5.1";
+  version = "1.5.7";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "unixwin";
     repo = "rubash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xsPCBoTdrVylbP5i+sQGh39WaImu+4ee0aSFzzxbCoI=";
+    hash = "sha256-kZ9saGQdUq6b811wx+Euc8W7WTFmhGJEoNKpn2yYRcg=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-FZ4yiWJJpkWecsprCvIE+pFla9WOddYRHpqjGHWw+KQ=";
+  cargoHash = "sha256-YhH8L2eCQLqY3ijQWNGyHBauekI6RsIEMuqEpH+DyUs=";
 
   doCheck = false; # Tests are running too slow.
 
