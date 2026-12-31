From: "CraigWatt" <87949406+CraigWatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] dvdnavtex: enable structured attributes
Date: Thu, 31 Dec 2026 20:10:02 +0000
Message-ID: <609935.patch.a83ec035167b@nixpkgs.nixlore.dev>
In-Reply-To: <609935@nixpkgs.nixlore.dev>
References: <609935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609935/commits/a83ec035167bbfc087b0206912993f8fd8d97976
X-GitHub-Login: CraigWatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231201002.VhrCfDRS4dZRIuXqojeIuUlS2o2EVizEUbOIPpY9o54@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/dv/dvdnavtex/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dv/dvdnavtex/package.nix b/pkgs/by-name/dv/dvdnavtex/package.nix
index 210976357d32..3d9fea7d82d5 100644
--- a/pkgs/by-name/dv/dvdnavtex/package.nix
+++ b/pkgs/by-name/dv/dvdnavtex/package.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SsISVM6tUAursWxcxG8BmwUwJoAhKL3BYfoyTjeTXz0=";
   };
 
+  __structuredAttrs = true;
   strictDeps = true;
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libdvdread ];
