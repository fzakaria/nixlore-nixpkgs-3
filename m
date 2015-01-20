From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Perl: TaskPlack 0.25 -> 0.28
Date: Tue, 20 Jan 2015 05:36:06 +0000
Message-ID: <5859.patch.2304c89aa4d2@nixpkgs.nixlore.dev>
In-Reply-To: <5859@nixpkgs.nixlore.dev>
References: <5859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5859/commits/2304c89aa4d2610f03bdf42735ba028be17aba10
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8ac137bfeb0b..7001c0c64117 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8670,10 +8670,10 @@ let self = _self // overrides; _self = with self; {
   };
 
   TaskPlack = buildPerlPackage rec {
-    name = "Task-Plack-0.25";
+    name = "Task-Plack-0.28";
     src = fetchurl {
       url = "mirror://cpan/modules/by-module/Task/${name}.tar.gz";
-      sha256 = "1mk3z7xis1akf8245qgw5mnnsl7570kdidx83nj81kv410pw2v43";
+      sha256 = "0ajwkyr9nwn11afi6fz6kx4bi7a3p8awjsldmsakz3sl0s42pmbr";
     };
     propagatedBuildInputs = [ Plack PSGI ];
   };
