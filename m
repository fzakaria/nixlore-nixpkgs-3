From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] jsonwatch: enable structuredAttrs
Date: Mon, 21 Dec 2026 13:37:48 +0000
Message-ID: <605542.patch.b204885a51a8@nixpkgs.nixlore.dev>
In-Reply-To: <605542@nixpkgs.nixlore.dev>
References: <605542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605542/commits/b204885a51a8b351759a9126f02d08ec07d36f6f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/js/jsonwatch/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/js/jsonwatch/package.nix b/pkgs/by-name/js/jsonwatch/package.nix
index 826886d73eb0..f81538cde3ee 100644
--- a/pkgs/by-name/js/jsonwatch/package.nix
+++ b/pkgs/by-name/js/jsonwatch/package.nix
@@ -16,6 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   cargoHash = "sha256-D29pmt97DYfpYa9EwK+IlggR3zQFGzOy/Ky01UGI3tg=";
+  __structuredAttrs = true;
 
   meta = {
     description = "Like watch -d but for JSON";
