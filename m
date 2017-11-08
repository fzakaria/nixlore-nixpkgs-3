From: "Jonathan C. Otsuka" <djgoku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang: 20.0 -> 20.1
Date: Wed, 08 Nov 2017 03:29:15 +0000
Message-ID: <31380.patch.442e238234fa@nixpkgs.nixlore.dev>
In-Reply-To: <31380@nixpkgs.nixlore.dev>
References: <31380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31380/commits/442e238234faf512e12a1d5d9cc70fba0dd4804b
X-GitHub-Login: djgoku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/R20.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/R20.nix b/pkgs/development/interpreters/erlang/R20.nix
index 8866d9848e7a..cf94a8800f9c 100644
--- a/pkgs/development/interpreters/erlang/R20.nix
+++ b/pkgs/development/interpreters/erlang/R20.nix
@@ -1,8 +1,8 @@
 { mkDerivation, fetchurl }:
 
 mkDerivation rec {
-  version = "20.0";
-  sha256 = "12dbay254ivnakwknjn5h55wndb0a0wqx55p156h8hwjhykj2kn0";
+  version = "20.1";
+  sha256 = "13f53lzgq2himg9kax41f66rzv5pjfrb1ln8b54yv9spkqx2hqqi";
 
   prePatch = ''
     substituteInPlace configure.in --replace '`sw_vers -productVersion`' '10.10'
