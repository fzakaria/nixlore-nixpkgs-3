From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopodder: 1.5.0 -> 1.5.1
Date: Sat, 26 Dec 2026 11:41:27 +0000
Message-ID: <607609.patch.c9f3dbeed915@nixpkgs.nixlore.dev>
In-Reply-To: <607609@nixpkgs.nixlore.dev>
References: <607609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607609/commits/c9f3dbeed9153c7ae6c08c2c2e1bb5a236cf5df4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopodder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
index cb810ff84e48..e78e702f624b 100644
--- a/pkgs/by-name/go/gopodder/package.nix
+++ b/pkgs/by-name/go/gopodder/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gopodder";
-  version = "1.5.0";
+  version = "1.5.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cbrgm";
     repo = "gopodder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ji5CujyQqEzQic6HTeFGrYj/F7QodaIY+XOeX+mFhDM=";
+    hash = "sha256-KGOtfdLsRTEhJtXoR9iwRxGFmpJMF124NgXfbCo1uAw=";
   };
 
-  vendorHash = "sha256-QUwC8xj3rHh1NMbOUqSVyx4RnFdlh2N10DzIku1C52g=";
+  vendorHash = "sha256-G9mQEtbdo0FMXQnqUX/kJJMwc4kybn9Xn4J03OB7bqQ=";
 
   dontPatchELF = true;
 
