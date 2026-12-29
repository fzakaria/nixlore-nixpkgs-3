From: "otakutyrant" <64188229+otakutyrant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayshot: remove otakutyrant from maintainers
Date: Tue, 29 Dec 2026 09:28:41 +0000
Message-ID: <608852.patch.74ffae931179@nixpkgs.nixlore.dev>
In-Reply-To: <608852@nixpkgs.nixlore.dev>
References: <608852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608852/commits/74ffae931179648cde7df72024034f9b47d297e1
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayshot/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
index 115b98ab383f..f587078d3041 100644
--- a/pkgs/by-name/wa/wayshot/package.nix
+++ b/pkgs/by-name/wa/wayshot/package.nix
@@ -76,7 +76,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       id3v1669
       Subserial
-      otakutyrant
     ];
     platforms = lib.platforms.linux;
     mainProgram = "wayshot";
