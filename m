From: =?utf-8?b?Q2xhZXMgV2FsbGluICjpn4vlmInoqqAp?= <claes.wallin@greatsinodevelopment.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] racket-minimal: Correct description: Dr. Racket, not Mr.
Date: Sat, 10 Feb 2018 05:35:19 +0000
Message-ID: <34801.patch.e87fb7108510@nixpkgs.nixlore.dev>
In-Reply-To: <34801@nixpkgs.nixlore.dev>
References: <34801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34801/commits/e87fb710851063b48731b4b8c4db2ae77270cd54
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/racket/minimal.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
index 900ee9f07e3e..6f9549dc426b 100644
--- a/pkgs/development/interpreters/racket/minimal.nix
+++ b/pkgs/development/interpreters/racket/minimal.nix
@@ -8,7 +8,7 @@ racket.overrideAttrs (oldAttrs: rec {
     sha256 = "0c565jy2y3gjl5lncd5adjsrj8c24p4i062kphv26ni5q1nn5ip5";
   };
 
-  description = "Racket without bundled packages, such as Mr Racket.";
+  description = "Racket without bundled packages, such as Dr. Racket.";
   longDescription = ''The essential package racket-libs is included,
     as well as libraries that live in collections. In particular, raco
     and the pkg library are still bundled.
