From: "Giulio Eulisse" <giulio.eulisse@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/networking/mpssh/default.nix
Date: Tue, 04 Jun 2019 13:52:40 +0000
Message-ID: <62662.patch.e6980dce6d64@nixpkgs.nixlore.dev>
In-Reply-To: <62662@nixpkgs.nixlore.dev>
References: <62662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62662/commits/e6980dce6d64452054cbcf575b8e895e5c5e6a6c
X-GitHub-Login: ktf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/tools/networking/mpssh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/mpssh/default.nix b/pkgs/tools/networking/mpssh/default.nix
index f4be98e22ef3..6ac7fe59ca87 100644
--- a/pkgs/tools/networking/mpssh/default.nix
+++ b/pkgs/tools/networking/mpssh/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     sha256 = "0iibzb9qrwf9wsmp2b8j76qw66ql8fw5jx02x82a22fsaznb5dng";
-    rev = "${version}";
+    rev = version;
     repo = pname;
     owner = "ndenev";
   };
