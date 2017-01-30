From: "Alistair Bill" <alistair.bill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neofetch: 3.0 -> 3.0.1
Date: Mon, 30 Jan 2017 16:14:06 +0000
Message-ID: <22295.patch.d6a7182493ae@nixpkgs.nixlore.dev>
In-Reply-To: <22295@nixpkgs.nixlore.dev>
References: <22295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22295/commits/d6a7182493aeba5f0a60ccde60929520ad055cd3
X-GitHub-Login: alistairbill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/neofetch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/neofetch/default.nix b/pkgs/tools/misc/neofetch/default.nix
index 92a2f589b301..2ecaae6a33f4 100644
--- a/pkgs/tools/misc/neofetch/default.nix
+++ b/pkgs/tools/misc/neofetch/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "neofetch-${version}";
-  version = "3.0";
+  version = "3.0.1";
   src = fetchFromGitHub {
     owner = "dylanaraps";
     repo = "neofetch";
     rev = version;
-    sha256 = "0z8sqbspf6j7yqy7wbd8ba3pfn836b0y8kmgkcyvswgjkcyh8m68";
+    sha256 = "0ccdgyn9m7vbrmjlsxdwv7cagsdg8hy8x4n1mx334pkqvl820jjn";
   };
 
   patchPhase = ''
