From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update doc/languages-frameworks/go.xml
Date: Thu, 26 Dec 2019 11:55:39 +0000
Message-ID: <76532.patch.8b6e7e997d6a@nixpkgs.nixlore.dev>
In-Reply-To: <76532@nixpkgs.nixlore.dev>
References: <76532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76532/commits/8b6e7e997d6a2e69a8d12b3a20588ff2737250d9
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Wael Nasreddine <wael.nasreddine@gmail.com>
---
 doc/languages-frameworks/go.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
index b55c40b546b1..18bc2244dd84 100644
--- a/doc/languages-frameworks/go.xml
+++ b/doc/languages-frameworks/go.xml
@@ -73,7 +73,7 @@ pet = buildGoModule rec {
     When `null` is used as a value, the derivation won't be a
     fixed-output derivation but disable the build sandbox instead. This can be useful outside
     of nixpkgs where re-generating the modSha256 on each mod.sum changes is cumbersome,
-    but will fail to build by Hydra, as builds with a disabled sanboxe are discouraged.
+    but will fail to build by Hydra, as builds with a disabled sandbox are discouraged.
     this in nixpkgs as Hydra won't build those packages.
   </para>
  </section>
