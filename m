From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qmplay2: 26.08.02 -> 26.12.21
Date: Sun, 02 Aug 2026 19:02:53 +0000
Message-ID: <548515.patch.9ffe85d8a7b4@nixpkgs.nixlore.dev>
In-Reply-To: <548515@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515/commits/9ffe85d8a7b4c7d1dbb1c187cae264e2d319b92a
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmplay2/sources.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
index 3712dfdd6682..ba25a9067135 100644
--- a/pkgs/by-name/qm/qmplay2/sources.nix
+++ b/pkgs/by-name/qm/qmplay2/sources.nix
@@ -5,13 +5,13 @@
     let
       self = {
         pname = "qmplay2";
-        version = "26.08.02";
+        version = "26.12.21";
 
         src = fetchFromGitHub {
           owner = "zaps166";
           repo = "QMPlay2";
           tag = self.version;
-          hash = "sha256-5y39RylYa+dvgAtxg1fh4y8UOJwPoKRfmrc0gGwL7vk=";
+          hash = "sha256-yid5YijRVVN74R9uUg8ORdZYK/+hSn7UL+Fs69w1axk=";
         };
       };
     in
@@ -19,13 +19,13 @@
 
   qmvk = {
     pname = "qmvk";
-    version = "0-unstable-2026-06-21";
+    version = "0-unstable-2026-11-25";
 
     src = fetchFromGitHub {
       owner = "zaps166";
       repo = "QmVk";
-      rev = "26ef419a3b91bc11856c714b3b932c62db098bf9";
-      hash = "sha256-EaOGXYjon1brDQx+l7C2jvUkYgkW+D1qP52JPiMr3H0=";
+      rev = "2869bea693bd6351c2166bdb17a8e648ab1395d5";
+      hash = "sha256-LXxwL0jDpV5V/pSf+5NiqG5tTj9/kmN4HW8IZjsVm2E=";
     };
   };
 }
