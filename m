From: "Adam Copp" <adamcopp@adamcopp4.lon.corp.google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add platform to vo-amrwbenc
Date: Wed, 07 Mar 2018 11:12:00 +0000
Message-ID: <36413.patch.e46b27cc90e0@nixpkgs.nixlore.dev>
In-Reply-To: <36413@nixpkgs.nixlore.dev>
References: <36413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36413/commits/e46b27cc90e0b6795e61605e96dd91d501721d09
X-GitHub-Login: Esteth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vo-amrwbenc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/vo-amrwbenc/default.nix b/pkgs/development/libraries/vo-amrwbenc/default.nix
index 70c5b5bda3e8..ba6e437ca3c3 100644
--- a/pkgs/development/libraries/vo-amrwbenc/default.nix
+++ b/pkgs/development/libraries/vo-amrwbenc/default.nix
@@ -17,5 +17,6 @@ stdenv.mkDerivation {
     description = "VisualOn Adaptive Multi Rate Wideband (AMR-WB) encoder";
     license = "stdenv.lib.licenses.apache";
     maintainers = [ stdenv.lib.maintainers.Esteth ];
+    platforms = stdenv.lib.platforms.unix;
   };
 }
