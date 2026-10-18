From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inngest: 1.45.1 -> 1.60.0
Date: Sun, 18 Oct 2026 04:47:58 +0000
Message-ID: <575488.patch.1af43d2f8fac@nixpkgs.nixlore.dev>
In-Reply-To: <575488@nixpkgs.nixlore.dev>
References: <575488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575488/commits/1af43d2f8fac251d564a3c60ee1d6c61637d1c2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inngest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
index 25ff6ed5bee1..1baa48985ab4 100644
--- a/pkgs/by-name/in/inngest/package.nix
+++ b/pkgs/by-name/in/inngest/package.nix
@@ -10,14 +10,14 @@
   testers,
 }:
 let
-  version = "1.45.1";
+  version = "1.60.0";
   websiteRev = "159c0ac611e85ec85ffe0a8c8bf2c4a0330bdb38";
 
   src = fetchFromGitHub {
     owner = "inngest";
     repo = "inngest";
     tag = "v${version}";
-    hash = "sha256-HdQHZb1JSPBe4zRbRSj4C2EtH91RUqZZxFHZpk5GRno=";
+    hash = "sha256-0Zs6SnU+Pv1r172OS7dxBd1H6wMeveKRgpdI6ThkCI0=";
   };
 
   website = fetchFromGitHub {
@@ -42,7 +42,7 @@ let
       pnpm = pnpm_10;
       sourceRoot = "${finalAttrs.src.name}/ui";
       fetcherVersion = 4;
-      hash = "sha256-zYosPseMgRdMPB07BXwfVD3KPR+uLaltbuzxJburSr0=";
+      hash = "sha256-cP+jQDbmP8drTlPKawzV3xmyGg/WLZim2iErzaTJOwg=";
     };
     pnpmRoot = "ui";
 
