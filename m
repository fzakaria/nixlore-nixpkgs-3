From: "Xing Yang" <xor@jecity.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez-tools: fix sha256 hash.
Date: Fri, 20 May 2016 22:29:04 +0000
Message-ID: <15588.patch.79d9be0be0f2@nixpkgs.nixlore.dev>
In-Reply-To: <15588@nixpkgs.nixlore.dev>
References: <15588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15588/commits/79d9be0be0f2f3e4f6c1b89c2112e62da299dd27
X-GitHub-Login: crossing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/bluetooth/bluez-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/bluetooth/bluez-tools/default.nix b/pkgs/tools/bluetooth/bluez-tools/default.nix
index 4469ba67b3b8..890220d2051e 100644
--- a/pkgs/tools/bluetooth/bluez-tools/default.nix
+++ b/pkgs/tools/bluetooth/bluez-tools/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
   src = fetchgit {
     inherit rev;
     url    = "https://github.com/khvzak/bluez-tools.git";
-    sha256 = "3f264d14ba8ef1b0d3c45e621a5c685035a60d789da64f64d25055047f45c55b";
+    sha256 = "0ylk10gfqlwmiz1k355axdhraixc9zym9f87xhag23934x64m8wa";
   };
   preConfigure = ''
     ./autogen.sh
