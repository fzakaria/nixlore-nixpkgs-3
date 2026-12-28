From: "rawquartz" <rawquartz@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] svt-av1: add rawquartz as maintainer
Date: Mon, 28 Dec 2026 15:20:24 +0000
Message-ID: <608535.patch.d463b84ea76c@nixpkgs.nixlore.dev>
In-Reply-To: <608535@nixpkgs.nixlore.dev>
References: <608535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608535/commits/d463b84ea76ced023bab887773c1b3561ae3247a
X-GitHub-Login: rawquartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sv/svt-av1/package.nix b/pkgs/by-name/sv/svt-av1/package.nix
index 8f9b8f01e61a..e2f43e96831c 100644
--- a/pkgs/by-name/sv/svt-av1/package.nix
+++ b/pkgs/by-name/sv/svt-av1/package.nix
@@ -66,5 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "SvtAv1EncApp";
     platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ rawquartz ];
   };
 })
