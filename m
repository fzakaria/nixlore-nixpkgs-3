From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oraclejdk: 8u191 -> 8u192
Date: Fri, 19 Oct 2018 12:53:29 +0000
Message-ID: <48708.patch.73f81b65eebe@nixpkgs.nixlore.dev>
In-Reply-To: <48708@nixpkgs.nixlore.dev>
References: <48708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48708/commits/73f81b65eebe97a3e0026c89e852727fa772013f
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/oraclejdk/jdk8psu-linux.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/oraclejdk/jdk8psu-linux.nix b/pkgs/development/compilers/oraclejdk/jdk8psu-linux.nix
index 48304b6af264..679e384bf3bf 100644
--- a/pkgs/development/compilers/oraclejdk/jdk8psu-linux.nix
+++ b/pkgs/development/compilers/oraclejdk/jdk8psu-linux.nix
@@ -1,11 +1,11 @@
 import ./jdk-linux-base.nix {
   productVersion = "8";
-  patchVersion = "191";
+  patchVersion = "192";
   downloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html;
-  sha256.i686-linux = "1dmnv3x28l0rdi92gpmcp38gpy3lf4pl441bijvjhi7j97kk60v4";
-  sha256.x86_64-linux = "0r8dvb0hahfybvf9wiv7904rn22n93bfc9x6pgypynj0w83rbhjk";
-  sha256.armv7l-linux = "0wgdr9ainzc2yc5qp6ncflnsdygpgrmv2af522djkc83skp5g70v";
-  sha256.aarch64-linux = "1rgwf0i9ikcjqbxkvr4x94y62m1kklfdhgqscxil479d5mg6akqz";
+  sha256.i686-linux = "1ki67svhh9i3qaqwq9yzvyzk5ipd7nbv2sl5l286vy9nk9kdgq8v";
+  sha256.x86_64-linux = "1hi3ldv8pwh24pr3hr9mj3i9biqi2kg6gd0kp43lqmn5gwaawd3d";
+  sha256.armv7l-linux = "0fz4f3dpgin9qp7556imry1x51p1c2vfwlbkv3j32mp1qpp2ppp8";
+  sha256.aarch64-linux = "1q56399kfn04nplr1hahrj9zhsnrvzgz0161i7lgihxw8fr88g5n";
   jceName = "jce_policy-8.zip";
   jceDownloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jce8-download-2133166.html;
   sha256JCE = "0n8b6b8qmwb14lllk2lk1q1ahd3za9fnjigz5xn65mpg48whl0pk";
