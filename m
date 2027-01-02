From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngrok: 3.39.16 -> 3.39.17
Date: Sat, 02 Jan 2027 10:46:47 +0000
Message-ID: <610506.patch.e195e810e404@nixpkgs.nixlore.dev>
In-Reply-To: <610506@nixpkgs.nixlore.dev>
References: <610506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610506/commits/e195e810e40478e334924626d3c22ba3f29819ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ng/ngrok/package.nix b/pkgs/by-name/ng/ngrok/package.nix
index 1c02b16fc834..683de3562a4d 100644
--- a/pkgs/by-name/ng/ngrok/package.nix
+++ b/pkgs/by-name/ng/ngrok/package.nix
@@ -6,23 +6,23 @@
 }:
 
 let
-  version = "3.39.16";
+  version = "3.39.17";
   sources = {
     i686-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/9QToFkEVvJg/ngrok-v3-3.39.16-linux-386";
-      hash = "sha256-SFjCRwEe+gL/mWjFOGVYUz40vab73Lryckxw56n4v/A=";
+      url = "https://bin.ngrok.com/a/3273uezqTRt/ngrok-v3-3.39.17-linux-386";
+      hash = "sha256-KbhAtBdUSxc054G4F6v2saTXmaCbB8xMpoadkezsy6A=";
     };
     x86_64-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/gaP43KdLZP5/ngrok-v3-3.39.16-linux-amd64";
-      hash = "sha256-KmQbrx9EP5IllJEghLkVNFQ1b08s0zUfBk/+zkJc+xk=";
+      url = "https://bin.ngrok.com/a/41yXKsce9Qo/ngrok-v3-3.39.17-linux-amd64";
+      hash = "sha256-t6/uPi70u0u7jF7lDjLpqKIlve6BdPmnju3PrNCxn+M=";
     };
     aarch64-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/9HcLRRQMyUo/ngrok-v3-3.39.16-linux-arm64";
-      hash = "sha256-XpQrrezX7u9NVzPRZWC+0c+pmS0R6wjjtFxevhCXBYI=";
+      url = "https://bin.ngrok.com/a/m82YtWYLfJU/ngrok-v3-3.39.17-linux-arm64";
+      hash = "sha256-sIMJIvpQtl9TdYdGjILSEVx4Zrherpz1Hl0n21ar8Jc=";
     };
     aarch64-darwin = fetchurl {
-      url = "https://bin.ngrok.com/a/cjpU8LZtPBp/ngrok-v3-3.39.16-darwin-arm64";
-      hash = "sha256-R+uMz2X/b1cAPz3LW2PeTn3MfIQbZX0bFGRHXH1bhEM=";
+      url = "https://bin.ngrok.com/a/8VMrE63Z9Ua/ngrok-v3-3.39.17-darwin-arm64";
+      hash = "sha256-YgkHIPAWfWA5GFRiFfUO4vu2q1X4ND7z1xlU35te+zY=";
     };
   };
 in
