From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certstream-server-go: 1.10.1 -> 1.10.2
Date: Thu, 17 Dec 2026 06:10:11 +0000
Message-ID: <603521.patch.3218716c7618@nixpkgs.nixlore.dev>
In-Reply-To: <603521@nixpkgs.nixlore.dev>
References: <603521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603521/commits/3218716c7618b6fd3a2d9b5b3b755dbfca443a27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certstream-server-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/certstream-server-go/package.nix b/pkgs/by-name/ce/certstream-server-go/package.nix
index 7d24b1c71eff..6020ba209bbf 100644
--- a/pkgs/by-name/ce/certstream-server-go/package.nix
+++ b/pkgs/by-name/ce/certstream-server-go/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "certstream-server-go";
-  version = "1.10.1";
+  version = "1.10.2";
 
   src = fetchFromGitHub {
     owner = "d-Rickyy-b";
     repo = "certstream-server-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mia5z/OwjTLsYbZ+IEV6vX2Q6Zu/vJIwGKpyOxZLmPM=";
+    hash = "sha256-t0i4SiYGXW/N2EvJulJHDFyYoDJyE6O7Gausqs8Zdxk=";
   };
 
-  vendorHash = "sha256-OHy5WRmq+Hv2p6KkgxuRtC1NJvpPgO+gS4ghF4MDEIE=";
+  vendorHash = "sha256-gU1ZYzBYHoC4+P/H9aT04WbItIYNOW1eXcaY3ZiG0HQ=";
 
   ldflags = [
     "-s"
