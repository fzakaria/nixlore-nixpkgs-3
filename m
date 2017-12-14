From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodejs: 9.2.0 -> 9.3.0
Date: Thu, 14 Dec 2017 22:41:27 +0000
Message-ID: <32686.patch.fa3d6c322e3d@nixpkgs.nixlore.dev>
In-Reply-To: <32686@nixpkgs.nixlore.dev>
References: <32686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32686/commits/fa3d6c322e3d26c2b7b0c7df09a48a426d9629ad
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v9.nix b/pkgs/development/web/nodejs/v9.nix
index 8a1cd2d148d1..1a2184d4cb9a 100644
--- a/pkgs/development/web/nodejs/v9.nix
+++ b/pkgs/development/web/nodejs/v9.nix
@@ -5,7 +5,7 @@ let
 in
   buildNodejs {
     inherit enableNpm;
-    version = "9.2.0";
-    sha256 = "1hmvwfbavk2axqz9kin8b5zsld25gznhvlz55h3yl6nwx9iz5jk4";
+    version = "9.3.0";
+    sha256 = "1kap1hi4am5advfp6yb3bd5nhd2wx2j72cjq8qqg7yh95xg0g25j";
     patches = lib.optionals stdenv.isDarwin [ ./no-xcode-v7.patch ];
   }
