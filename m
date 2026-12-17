From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellij-unwrapped: add PerchunPak to maintainers
Date: Thu, 17 Dec 2026 18:11:45 +0000
Message-ID: <603872.patch.b6583f42db17@nixpkgs.nixlore.dev>
In-Reply-To: <603872@nixpkgs.nixlore.dev>
References: <603872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603872/commits/b6583f42db176e37e0e7037d7a2cac2d6d220bc3
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ze/zellij-unwrapped/package.nix b/pkgs/by-name/ze/zellij-unwrapped/package.nix
index 4451bb0a8960..adee3d33338c 100644
--- a/pkgs/by-name/ze/zellij-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zellij-unwrapped/package.nix
@@ -126,6 +126,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       abbe
       matthiasbeyer
       ryan4yin
+      PerchunPak
     ];
     mainProgram = "zellij";
   };
