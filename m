From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] openttd: use FluidR3_GM.sf2
Date: Thu, 24 Dec 2026 03:00:57 +0000
Message-ID: <606757.patch.d868ebebc06b@nixpkgs.nixlore.dev>
In-Reply-To: <606757@nixpkgs.nixlore.dev>
References: <606757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606757/commits/d868ebebc06b26a52d292ed8f9091658cbfe0455
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index fb1743e66750..a4cae5954236 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -28,7 +28,7 @@
   versionCheckHook,
   xz,
   zlib,
-  soundfont-name ? "FluidR3_GM2-2",
+  soundfont-name ? "FluidR3_GM",
   withFluidSynth ? true,
   withOpenGFX ? true,
   withOpenMSX ? true,
