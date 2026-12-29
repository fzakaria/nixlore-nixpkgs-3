From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotests: 1.10.0 -> 1.10.1
Date: Tue, 29 Dec 2026 07:35:39 +0000
Message-ID: <608834.patch.3d2240cd7d6e@nixpkgs.nixlore.dev>
In-Reply-To: <608834@nixpkgs.nixlore.dev>
References: <608834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608834/commits/3d2240cd7d6e3ce7342987d25323184223a8032e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotests/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gotests/package.nix b/pkgs/by-name/go/gotests/package.nix
index 3032fb9516e4..6034ff390bf3 100644
--- a/pkgs/by-name/go/gotests/package.nix
+++ b/pkgs/by-name/go/gotests/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gotests";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "cweill";
     repo = "gotests";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-S7/m+D2jpKQHh07Xdq/0itccGHGNZQr2O1aWpaXCw/Y=";
+    sha256 = "sha256-v7EKDc5j2YxXjpgc7GbO3DCwzPKSKiydxR7XEA69e+c=";
   };
 
   vendorHash = "sha256-eflitwlIWcyR6vBna3YjHpeNjGMbFJJjXpk9NXuR2+I=";
