From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_unsure:_0.5.0-unstable-2026-11-12_=E2=86=92_0.6.0?=
Date: Mon, 21 Dec 2026 23:11:44 +0000
Message-ID: <605756.patch.1680b3e1a00d@nixpkgs.nixlore.dev>
In-Reply-To: <605756@nixpkgs.nixlore.dev>
References: <605756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605756/commits/1680b3e1a00d598c2745db54c88155535a359c58
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsure/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unsure/package.nix b/pkgs/by-name/un/unsure/package.nix
index 9bc00b3698f9..98440117e0b7 100644
--- a/pkgs/by-name/un/unsure/package.nix
+++ b/pkgs/by-name/un/unsure/package.nix
@@ -35,5 +35,5 @@ buildDartApplication (finalAttrs: {
     repo = "unsure";
     rev = "9e2da5ef67fd084891e1962185643064e4ca0f8b";
   };
-  version = "0.5.0-unstable-2026-11-12";
+  version = "0.6.0";
 })
