From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update doc/languages-frameworks/go.xml
Date: Thu, 26 Dec 2019 11:55:40 +0000
Message-ID: <76532.patch.bde4510999bf@nixpkgs.nixlore.dev>
In-Reply-To: <76532@nixpkgs.nixlore.dev>
References: <76532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76532/commits/bde4510999bfadc60a4e944bca19eda859327788
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Wael Nasreddine <wael.nasreddine@gmail.com>
---
 doc/languages-frameworks/go.xml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
index 18bc2244dd84..53c891e66f87 100644
--- a/doc/languages-frameworks/go.xml
+++ b/doc/languages-frameworks/go.xml
@@ -74,7 +74,6 @@ pet = buildGoModule rec {
     fixed-output derivation but disable the build sandbox instead. This can be useful outside
     of nixpkgs where re-generating the modSha256 on each mod.sum changes is cumbersome,
     but will fail to build by Hydra, as builds with a disabled sandbox are discouraged.
-    this in nixpkgs as Hydra won't build those packages.
   </para>
  </section>
 
