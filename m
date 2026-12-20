From: "Alessandro Suha" <plarpoon@zandark.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ps3-disc-dumper: add Plarpoon to maintainers
Date: Sun, 20 Dec 2026 00:33:18 +0000
Message-ID: <604867.patch.f8e4c316d1a8@nixpkgs.nixlore.dev>
In-Reply-To: <604867@nixpkgs.nixlore.dev>
References: <604867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604867/commits/f8e4c316d1a896178e1f88a4c178798a52f59301
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps3-disc-dumper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
index c84632bc3630..640c696f00a8 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/package.nix
+++ b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
@@ -86,6 +86,7 @@ buildDotnetModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       evanjs
       gepbird
+      Plarpoon
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "ps3-disc-dumper";
