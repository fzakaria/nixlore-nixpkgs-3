From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] php: pcre test blocks -small channels as well
Date: Sat, 11 Nov 2017 16:05:06 +0000
Message-ID: <31526.patch.88195b9863b5@nixpkgs.nixlore.dev>
In-Reply-To: <31526@nixpkgs.nixlore.dev>
References: <31526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31526/commits/88195b9863b59b40a167ed134df89844ee1fb2fe
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-small.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 28f1340caf8d..e9f3cfb4de53 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -40,6 +40,7 @@ in rec {
         nat
         nfs3
         openssh
+        php-pcre
         proxy
         simple;
       installer = {
