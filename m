From: "Kamil Chmielewski" <kamil.chm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/78] golint: FIX proper link to godeps file
Date: Mon, 06 Jun 2016 01:50:39 +0000
Message-ID: <16017.patch.9e80bfed89e1@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017/commits/9e80bfed89e1fe1a3612ebcea3d0553158fb2791
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/golint/deps.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/golint/deps.json b/pkgs/development/tools/golint/deps.json
index 7a751431e816..bc1b079376a1 100644
--- a/pkgs/development/tools/golint/deps.json
+++ b/pkgs/development/tools/golint/deps.json
@@ -1,8 +1,8 @@
 [
   {
-    "include": "pkgs/development/go-modules/libs.json",
+    "include": "../../libs.json",
     "packages": [
       "golang.org/x/tools"
     ]
   }
-]
\ No newline at end of file
+]
