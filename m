From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dejsonlz4: define only pname
Date: Sun, 02 Dec 2018 06:41:12 +0000
Message-ID: <51373.patch.42837b675219@nixpkgs.nixlore.dev>
In-Reply-To: <51373@nixpkgs.nixlore.dev>
References: <51373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51373/commits/42837b6752196bd1cbec28d3c58e629f622e1a86
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/dejsonlz4/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/compression/dejsonlz4/default.nix b/pkgs/tools/compression/dejsonlz4/default.nix
index 3f475913a0fa..4046ba9a4da4 100644
--- a/pkgs/tools/compression/dejsonlz4/default.nix
+++ b/pkgs/tools/compression/dejsonlz4/default.nix
@@ -1,6 +1,5 @@
 { stdenv, fetchFromGitHub }:
 stdenv.mkDerivation rec {
-    name = "${pname}-${version}";
     pname = "dejsonlz4";
     version = "1.1";
     src = fetchFromGitHub {
