From: "Josef Grieb" <josef.grieb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] workmux: add _1Jo1 to maintainers
Date: Fri, 04 Dec 2026 13:06:06 +0000
Message-ID: <597493.patch.2ffc760dd2f1@nixpkgs.nixlore.dev>
In-Reply-To: <597493@nixpkgs.nixlore.dev>
References: <597493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597493/commits/2ffc760dd2f1876d2f0f2a10eae72fa1a3f32456
X-GitHub-Login: 1Jo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204130606.mdKxiKcTuZBdtBs36VJi1mTZ6Mhp0YDAQmZ5Hql1Mb8@z>

---
 pkgs/by-name/wo/workmux/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/workmux/package.nix b/pkgs/by-name/wo/workmux/package.nix
index 6230c7f6f50e..8ef6ef2205a4 100644
--- a/pkgs/by-name/wo/workmux/package.nix
+++ b/pkgs/by-name/wo/workmux/package.nix
@@ -102,7 +102,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/raine/workmux/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     mainProgram = "workmux";
-    maintainers = with lib.maintainers; [ sei40kr ];
+    maintainers = with lib.maintainers; [
+      sei40kr
+      _1Jo1
+    ];
     platforms = lib.platforms.unix;
   };
 })
