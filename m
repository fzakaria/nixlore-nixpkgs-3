From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lact: add keenanweaver to maintainers
Date: Wed, 23 Dec 2026 19:21:38 +0000
Message-ID: <606584.patch.4015fb096e1d@nixpkgs.nixlore.dev>
In-Reply-To: <606584@nixpkgs.nixlore.dev>
References: <606584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606584/commits/4015fb096e1db12cc343c914a65d87519fa24e2c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lact/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index f45c9724ba73..8c204452fd42 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -121,6 +121,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       atemu
       cything
       johnrtitor
+      keenanweaver
     ];
     platforms = lib.platforms.linux;
     mainProgram = "lact";
