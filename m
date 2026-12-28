From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xdg-utils: enable structuredAttrs
Date: Mon, 28 Dec 2026 23:21:56 +0000
Message-ID: <608719.patch.40be6841887d@nixpkgs.nixlore.dev>
In-Reply-To: <608719@nixpkgs.nixlore.dev>
References: <608719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608719/commits/40be6841887dece5ae174b03282a8e46790d9a64
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-utils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xd/xdg-utils/package.nix b/pkgs/by-name/xd/xdg-utils/package.nix
index c8037466a8c6..588af09ea703 100644
--- a/pkgs/by-name/xd/xdg-utils/package.nix
+++ b/pkgs/by-name/xd/xdg-utils/package.nix
@@ -377,6 +377,8 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.freedesktop.org/wiki/Software/xdg-utils/";
     downloadPage = "https://gitlab.freedesktop.org/xdg/xdg-utils";
