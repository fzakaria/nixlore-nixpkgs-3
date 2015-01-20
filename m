From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Perl: update NetAmazonEC2 hash
Date: Tue, 20 Jan 2015 05:36:05 +0000
Message-ID: <5859.patch.7755b72d248d@nixpkgs.nixlore.dev>
In-Reply-To: <5859@nixpkgs.nixlore.dev>
References: <5859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5859/commits/7755b72d248dc48540e791c438435e0336f74bba
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not claim to understand why this has changed.
---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 18e50ffdfa4e..8ac137bfeb0b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -6733,7 +6733,7 @@ let self = _self // overrides; _self = with self; {
     name = "Net-Amazon-EC2-0.14-stanaka-bc66577e13";
     src = fetchurl {
       url = https://github.com/stanaka/net-amazon-ec2/zipball/bc66577e1312e828e252937d95f9f5f637af6a0b;
-      sha256 = "1c0k3addkaaf4zj7z87svm9xc3c06v0r06rf5rpqmps413lqisbn";
+      sha256 = "1a46lcphsrvi0ypgk64qwan3zfar6f1ha4z2w4ly7ga6lwrb2a1c";
       name  = "${name}.zip";
     };
     buildInputs = [ pkgs.unzip ];
