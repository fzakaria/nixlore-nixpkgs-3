From: "Jiri Danek" <jdanek@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mono: 5.16.0.220 -> 5.18.1.0
Date: Tue, 02 Apr 2019 14:02:44 +0000
Message-ID: <58797.patch.f46f60ac9b9f@nixpkgs.nixlore.dev>
In-Reply-To: <58797@nixpkgs.nixlore.dev>
References: <58797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58797/commits/f46f60ac9b9f1073234de3cc8dc3cb041f55afa6
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mono/5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/mono/5.nix b/pkgs/development/compilers/mono/5.nix
index 2b987b08364c..e7a421382515 100644
--- a/pkgs/development/compilers/mono/5.nix
+++ b/pkgs/development/compilers/mono/5.nix
@@ -2,7 +2,7 @@
 
 callPackage ./generic.nix (rec {
   inherit Foundation libobjc;
-  version = "5.16.0.220";
-  sha256 = "1qwdmxssplfdb5rq86f1j8lskvr9dfk5c8hqz9ic09ml69r8c87l";
+  version = "5.18.1.0";
+  sha256 = "1w540f6r84shih0vrxa4h7q1ix1vx6zg0g10vcn95alg9ysqyam9";
   enableParallelBuilding = false;
 })
