From: "c74d" <8573dd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustRegistry: 2016-09-29 -> 2016-10-29
Date: Sat, 29 Oct 2016 21:24:26 +0000
Message-ID: <19979.patch.aef020c232e3@nixpkgs.nixlore.dev>
In-Reply-To: <19979@nixpkgs.nixlore.dev>
References: <19979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19979/commits/aef020c232e3f3c693aab8b8930ff871abbe2363
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the `rustRegistry` package from version 2016-09-29, revision
rust-lang/crates.io-index@12dc47026cadf5aa2823c9d0fdd055b9f2c0f52c, to
version 2016-10-29, revision
rust-lang/crates.io-index@623cc0d9328bfb949b54209443f2b4f06c41961e.

I have tested this patch per nixpkgs manual section 11.1 ("Making
patches").
---
 pkgs/top-level/rust-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
index 20cc1396653a..332fe71f64fa 100644
--- a/pkgs/top-level/rust-packages.nix
+++ b/pkgs/top-level/rust-packages.nix
@@ -7,9 +7,9 @@
 { runCommand, fetchFromGitHub, git }:
 
 let
-  version = "2016-09-29";
-  rev = "12dc47026cadf5aa2823c9d0fdd055b9f2c0f52c";
-  sha256 = "0la6wlnbiwjixcxbq6k0d8m5js8lk5wz5f3mvdx8hwl5car20w6m";
+  version = "2016-10-29";
+  rev = "623cc0d9328bfb949b54209443f2b4f06c41961e";
+  sha256 = "1jyb0ixnrxb7m0c18p6yfi6x8rsy3yz5yc3nyz9f462fr4g6azcs";
 
   src = fetchFromGitHub {
       inherit rev;
