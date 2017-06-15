From: "Stefan Lau" <github@stefanlau.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustRegistry: 2017-05-31 -> 2017-06-15
Date: Thu, 15 Jun 2017 10:34:59 +0000
Message-ID: <26590.patch.c2579aeec51f@nixpkgs.nixlore.dev>
In-Reply-To: <26590@nixpkgs.nixlore.dev>
References: <26590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26590/commits/c2579aeec51fd8c76eaddb125c280ac49ddec226
X-GitHub-Login: selaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/rust-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
index 2fa9ac926d75..74322697abee 100644
--- a/pkgs/top-level/rust-packages.nix
+++ b/pkgs/top-level/rust-packages.nix
@@ -7,9 +7,9 @@
 { runCommand, fetchFromGitHub, git }:
 
 let
-  version = "2017-05-31";
-  rev = "d85037df75a945b5a368d6ceaa7e030b67473a51";
-  sha256 = "0567lfjxvbn4pb39557yfdq1nm4ssgbvzvzkrdqnx9sx5xyx7n4s";
+  version = "2017-06-15";
+  rev = "fcab8c202b246bc1deb52b0cdfdd8587d4eb4637";
+  sha256 = "0mg36w7i4nazdv6b1axh27kzv6rz30xxlcq992fagsyc6layy9vr";
 
   src = fetchFromGitHub {
       inherit rev;
