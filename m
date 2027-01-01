From: "Alessandro Suha" <plarpoon@zandark.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ps3-disc-dumper: add Plarpoon to maintainers
Date: Fri, 01 Jan 2027 01:11:58 +0000
Message-ID: <610011.patch.2648b82ec61b@nixpkgs.nixlore.dev>
In-Reply-To: <610011@nixpkgs.nixlore.dev>
References: <610011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610011/commits/2648b82ec61b59263fadf403467b8c51684fb144
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f8e4c316d1a896178e1f88a4c178798a52f59301)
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
