From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngrok: 3.39.13 -> 3.39.16
Date: Sun, 20 Dec 2026 23:16:34 +0000
Message-ID: <605257.patch.fd213ff91c7e@nixpkgs.nixlore.dev>
In-Reply-To: <605257@nixpkgs.nixlore.dev>
References: <605257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605257/commits/fd213ff91c7e5befabd3b1e8be873aca24f88d90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ng/ngrok/package.nix b/pkgs/by-name/ng/ngrok/package.nix
index 2185195adb61..1c02b16fc834 100644
--- a/pkgs/by-name/ng/ngrok/package.nix
+++ b/pkgs/by-name/ng/ngrok/package.nix
@@ -6,23 +6,23 @@
 }:
 
 let
-  version = "3.39.13";
+  version = "3.39.16";
   sources = {
     i686-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/bXbZMkw2tQW/ngrok-v3-3.39.13-linux-386";
-      hash = "sha256-Wu0jSajA4ruVGDMFRznKb+R+agfDutVBrK0/mMBFMxs=";
+      url = "https://bin.ngrok.com/a/9QToFkEVvJg/ngrok-v3-3.39.16-linux-386";
+      hash = "sha256-SFjCRwEe+gL/mWjFOGVYUz40vab73Lryckxw56n4v/A=";
     };
     x86_64-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/2u8ZAPuZnnL/ngrok-v3-3.39.13-linux-amd64";
-      hash = "sha256-Q5k4S/TWpa1lE2dwqTFTbbnpeRH1JobjQZ3ENKdN918=";
+      url = "https://bin.ngrok.com/a/gaP43KdLZP5/ngrok-v3-3.39.16-linux-amd64";
+      hash = "sha256-KmQbrx9EP5IllJEghLkVNFQ1b08s0zUfBk/+zkJc+xk=";
     };
     aarch64-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/gNfeve1VDdJ/ngrok-v3-3.39.13-linux-arm64";
-      hash = "sha256-uVEr2+z8FJUQ9fC80Y16BtAz1+KjcfdrN81VtE8D5bU=";
+      url = "https://bin.ngrok.com/a/9HcLRRQMyUo/ngrok-v3-3.39.16-linux-arm64";
+      hash = "sha256-XpQrrezX7u9NVzPRZWC+0c+pmS0R6wjjtFxevhCXBYI=";
     };
     aarch64-darwin = fetchurl {
-      url = "https://bin.ngrok.com/a/aRfC2Kft1Jc/ngrok-v3-3.39.13-darwin-arm64";
-      hash = "sha256-aGwy8dav+GTrLyId7clzAtexz4Y8a3HlfrgBDWUoQyE=";
+      url = "https://bin.ngrok.com/a/cjpU8LZtPBp/ngrok-v3-3.39.16-darwin-arm64";
+      hash = "sha256-R+uMz2X/b1cAPz3LW2PeTn3MfIQbZX0bFGRHXH1bhEM=";
     };
   };
 in
