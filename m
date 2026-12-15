From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns: 5.1.7 -> 5.1.8
Date: Tue, 15 Dec 2026 02:09:49 +0000
Message-ID: <602605.patch.c7c1b5d952de@nixpkgs.nixlore.dev>
In-Reply-To: <602605@nixpkgs.nixlore.dev>
References: <602605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602605/commits/c7c1b5d952de9fa7653274d70d83d25aebc8afa0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
index b930c1a07bdc..e5e6c0b15ee9 100644
--- a/pkgs/by-name/pd/pdns/package.nix
+++ b/pkgs/by-name/pd/pdns/package.nix
@@ -27,11 +27,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdns";
-  version = "5.1.7";
+  version = "5.1.8";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/pdns-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-cMsknOv5gihdRMQXBK0VJNNznVneBTSDLFdvladZU6Y=";
+    hash = "sha256-w8d5yMRvopV+WVCLoyTuvLBL7Ws7YX9nQhFx06LPT/U=";
   };
   # redact configure flags from version output to reduce closure size
   patches = [ ./version.patch ];
