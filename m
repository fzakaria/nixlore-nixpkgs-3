From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] qui: 1.39.0 -> 1.40.0
Date: Thu, 24 Dec 2026 09:41:14 +0000
Message-ID: <606832.patch.a15e0c124520@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/a15e0c12452054863c80abd38ab28f72956d1928
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094114.ScE2fdJ_8k54vJWjBw738KYCnrIIoKRC_T6bSNpZknw@z>

(cherry picked from commit 2564cff6a27411202b02317eaf0703dddd4deece)
---
 pkgs/by-name/qu/qui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index b0e312e21539..5c8e8124065f 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -18,12 +18,12 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "qui";
-  version = "1.39.0";
+  version = "1.40.0";
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "qui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-32/OOLeD8y/Qc42OSbwhD/Et1t7vWJzUJ3Y77YEezpk=";
+    hash = "sha256-bybE2vD3jQovqzqtSsBGr1Mu4jaj/KfZh+3WS4APAzs=";
   };
 
   vendorHash = "sha256-K7JiV/R0RENiT7wcMLF5QiLUdGd1RxmYkfnOy9zcXJk=";
