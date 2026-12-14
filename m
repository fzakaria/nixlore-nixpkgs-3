From: "Aleksander Zien" <Aleks@nderZien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nimbra: add m1m3-50 to maintainers
Date: Mon, 14 Dec 2026 13:30:57 +0000
Message-ID: <602322.patch.d604fdcb1e7f@nixpkgs.nixlore.dev>
In-Reply-To: <602322@nixpkgs.nixlore.dev>
References: <602322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602322/commits/d604fdcb1e7fc767413e18a3d8e4c4c48f04cfb4
X-GitHub-Login: m1m3-50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimbra/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nimbra/package.nix b/pkgs/by-name/ni/nimbra/package.nix
index cb2265a6a17e..87e9dd4d4de7 100644
--- a/pkgs/by-name/ni/nimbra/package.nix
+++ b/pkgs/by-name/ni/nimbra/package.nix
@@ -172,6 +172,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "A calm, fast email client";
     homepage = "https://github.com/nimbra-mail/desktop";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ m1m3-50 ];
     # Upstream also builds for macOS and Windows; WebKitGTK is Linux's web view.
     platforms = lib.platforms.linux;
     mainProgram = "nimbra";
