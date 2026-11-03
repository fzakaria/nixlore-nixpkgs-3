From: "devmobasa" <4170275+devmobasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wayscriber: add devmobasa and PerchunPak to maintainers
Date: Tue, 03 Nov 2026 18:29:45 +0000
Message-ID: <582779.patch.0c62872bab42@nixpkgs.nixlore.dev>
In-Reply-To: <582779@nixpkgs.nixlore.dev>
References: <582779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582779/commits/0c62872bab42e44b47525aadfe634351a91c7021
X-GitHub-Login: devmobasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini Neon
---
 pkgs/by-name/wa/wayscriber/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wayscriber/package.nix b/pkgs/by-name/wa/wayscriber/package.nix
index 566f9a15d24f..4bf02fde89f2 100644
--- a/pkgs/by-name/wa/wayscriber/package.nix
+++ b/pkgs/by-name/wa/wayscriber/package.nix
@@ -97,6 +97,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       leiserfg
+      devmobasa
+      PerchunPak
     ];
     mainProgram = "wayscriber";
     platforms = lib.platforms.linux;
