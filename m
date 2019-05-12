From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl8821ce: update for Linux 5.0 and 5.1 compatibility
Date: Sun, 12 May 2019 01:43:00 +0000
Message-ID: <61332.patch.9a0eab2a0669@nixpkgs.nixlore.dev>
In-Reply-To: <61332@nixpkgs.nixlore.dev>
References: <61332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61332/commits/9a0eab2a0669f0c4113116fcdd236ec93c48c2c7
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8821ce/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8821ce/default.nix b/pkgs/os-specific/linux/rtl8821ce/default.nix
index 4be462991223..5a5a53cabf31 100644
--- a/pkgs/os-specific/linux/rtl8821ce/default.nix
+++ b/pkgs/os-specific/linux/rtl8821ce/default.nix
@@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "tomaspinho";
     repo = "rtl8821ce";
-    rev = "ab6154e150bbc7d12b0525d4cc1298ae196e45de";
-    sha256 = "1my0hidqnv4s7hi5897m81pq0sjw05np0g27hlkg9fwb83b5kzsg";
+    rev = "66097bb98c8eb9e009865b9b6a610d56d3fd6f05";
+    sha256 = "10l6ja2s7p189ibhnyqlj41zv4323x21fa50k082ahg32fln92j9";
   };
 
   hardeningDisable = [ "pic" ];
