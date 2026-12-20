From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pantheon.elementary-notifications: 8.1.2 -> 9.0.0
Date: Sun, 20 Dec 2026 06:29:25 +0000
Message-ID: <604953.patch.9298460aaa9a@nixpkgs.nixlore.dev>
In-Reply-To: <604953@nixpkgs.nixlore.dev>
References: <604953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604953/commits/9298460aaa9a955c9adca5a47bec58d93df299fa
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/notifications/compare/8.1.2...9.0.0
---
 .../pantheon/services/elementary-notifications/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/services/elementary-notifications/default.nix b/pkgs/desktops/pantheon/services/elementary-notifications/default.nix
index fa96bd9e7141..0b4953ae4db9 100644
--- a/pkgs/desktops/pantheon/services/elementary-notifications/default.nix
+++ b/pkgs/desktops/pantheon/services/elementary-notifications/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "elementary-notifications";
-  version = "8.1.2";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "notifications";
     tag = version;
-    hash = "sha256-qod76RSsCO9NvjnYTLRW6P1UyR1K6Uu9fEjU2WgHUWk=";
+    hash = "sha256-Suj8vSlVaXyEImv7JKfBwc7yrsmQ8Rlmidv4+HRKA4o=";
   };
 
   strictDeps = true;
