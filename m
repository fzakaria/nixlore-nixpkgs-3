From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kargo: 1.11.4 -> 1.12.9
Date: Sat, 14 Nov 2026 10:51:20 +0000
Message-ID: <588070.patch.7a6fa7868032@nixpkgs.nixlore.dev>
In-Reply-To: <588070@nixpkgs.nixlore.dev>
References: <588070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588070/commits/7a6fa786803203f33fe7cfc7798ec9228e5cbe08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kargo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kargo/package.nix b/pkgs/by-name/ka/kargo/package.nix
index 77c795915dca..7bbab21f7b16 100644
--- a/pkgs/by-name/ka/kargo/package.nix
+++ b/pkgs/by-name/ka/kargo/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kargo";
-  version = "1.11.4";
+  version = "1.12.9";
 
   src = fetchFromGitHub {
     owner = "akuity";
     repo = "kargo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z3Gtza2mLa/ii4a9/D+AwBzixFVV7wuHJQABplXD90Y=";
+    hash = "sha256-ScAzWYgR8lE/a3ZWZRzUwOBOswcXB9BhhBD8ZOC5g7A=";
   };
 
-  vendorHash = "sha256-G0YMzEZdMueR9u/xi5J7Ne2TM2kkDk9BEZrT0cMR7fk=";
+  vendorHash = "sha256-kYzib5jSkeiBbgICEfENHLaX5tlPYSjDt2IIxNwU0ao=";
 
   subPackages = [ "cmd/cli" ];
 
