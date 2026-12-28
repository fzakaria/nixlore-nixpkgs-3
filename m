From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gowall: 0.2.4 -> 0.2.5
Date: Mon, 28 Dec 2026 22:34:27 +0000
Message-ID: <608697.patch.83359adec4f2@nixpkgs.nixlore.dev>
In-Reply-To: <608697@nixpkgs.nixlore.dev>
References: <608697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608697/commits/83359adec4f2b524894e06e26fc7832e0f95443e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gowall/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gowall/package.nix b/pkgs/by-name/go/gowall/package.nix
index 245d95d910d4..941802239830 100644
--- a/pkgs/by-name/go/gowall/package.nix
+++ b/pkgs/by-name/go/gowall/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gowall";
-  version = "0.2.4";
+  version = "0.2.5";
 
   src = fetchFromGitHub {
     owner = "Achno";
     repo = "gowall";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-mogjHIsm+N3/wtrfayiKuYe6REPVrt8xLZDpgdKkX34=";
+    hash = "sha256-jyYPct1DiGs7lLfcSmANXQtJYBZQHbNxs8f3PAFl5Zs=";
   };
 
-  vendorHash = "sha256-nRmW7jGcURbrXVwg5kxmloet2aV2s8JjhEeO1KybtME=";
+  vendorHash = "sha256-GoOz6S0l0Wllmwg6snOIORL/3GmycIHyjsPEzCrgvJo=";
 
   nativeBuildInputs = [
     installShellFiles
