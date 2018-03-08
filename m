From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bundler: 1.14.6 -> 1.16.1
Date: Thu, 08 Mar 2018 04:16:23 +0000
Message-ID: <36485.patch.16aff97b3586@nixpkgs.nixlore.dev>
In-Reply-To: <36485@nixpkgs.nixlore.dev>
References: <36485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36485/commits/16aff97b3586e64f062f230a095196f89e01636f
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1/bin/bundle -h` got 0 exit code
- ran `/nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1/bin/bundle --help` got 0 exit code
- ran `/nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1/bin/bundle help` got 0 exit code
- ran `/nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1/bin/bundle -v` and found version 1.16.1
- ran `/nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1/bin/bundle --version` and found version 1.16.1
- ran `/nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1/bin/bundle version` and found version 1.16.1
- found 1.16.1 with grep in /nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1
- found 1.16.1 in filename of file in /nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1
---
 pkgs/development/ruby-modules/bundler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ruby-modules/bundler/default.nix b/pkgs/development/ruby-modules/bundler/default.nix
index 6ba1d5f10ec1..894c9df558e8 100644
--- a/pkgs/development/ruby-modules/bundler/default.nix
+++ b/pkgs/development/ruby-modules/bundler/default.nix
@@ -4,8 +4,8 @@ buildRubyGem rec {
   inherit ruby;
   name = "${gemName}-${version}";
   gemName = "bundler";
-  version = "1.14.6";
-  source.sha256 = "0h3x2csvlz99v2ryj1w72vn6kixf7rl35lhdryvh7s49brnj0cgl";
+  version = "1.16.1";
+  source.sha256 = "1s2nq4qnffxg3kwrk7cnwxcvfihlhxm9absl2l6d3qckf3sy1f22";
   dontPatchShebangs = true;
 
   postFixup = ''
