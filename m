From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.contractor: 0.3.5 -> 9.0.0
Date: Sun, 20 Dec 2026 17:12:01 +0000
Message-ID: <605128.patch.01d7ebc1ab2a@nixpkgs.nixlore.dev>
In-Reply-To: <605128@nixpkgs.nixlore.dev>
References: <605128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605128/commits/01d7ebc1ab2afc93fe6ee471d9617890e2da9c05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/pantheon/services/contractor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/services/contractor/default.nix b/pkgs/desktops/pantheon/services/contractor/default.nix
index c7f363654357..85824167daf6 100644
--- a/pkgs/desktops/pantheon/services/contractor/default.nix
+++ b/pkgs/desktops/pantheon/services/contractor/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "contractor";
-  version = "0.3.5";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "contractor";
     rev = version;
-    hash = "sha256-S6HFX4pyWasrxPkplVh2FJ0XoAqiDc7lNQjQT//hHOs=";
+    hash = "sha256-/XXufVMVBeCX7ghoUpQeSFVBVKckMqFWwBnLd9CbAAE=";
   };
 
   nativeBuildInputs = [
