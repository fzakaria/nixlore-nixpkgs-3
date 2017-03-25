From: "Stewart Mackenzie" <setori88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] current rustRegistry doesn't have the clap 2.22.1
Date: Sat, 25 Mar 2017 21:15:03 +0000
Message-ID: <24338.patch.5cc45503f28e@nixpkgs.nixlore.dev>
In-Reply-To: <24338@nixpkgs.nixlore.dev>
References: <24338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24338/commits/5cc45503f28ef69cb83d41435fc152838df289cd
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update rustRegistry
---
 pkgs/top-level/rust-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
index 6fcd0fca17a0..f5d0d9a9f47f 100644
--- a/pkgs/top-level/rust-packages.nix
+++ b/pkgs/top-level/rust-packages.nix
@@ -7,9 +7,9 @@
 { runCommand, fetchFromGitHub, git }:
 
 let
-  version = "2017-03-22";
-  rev = "2458be6157706b6c92e37baa19703c15d89f6b3a";
-  sha256 = "19ij0fqy5j4lz73w4p29wv4gsxhs345ajxm4bxpq6gx2h4x6qk06";
+  version = "2017-03-26";
+  rev = "ecfb98716ea731f30a869166f00194d58e1e5ab4";
+  sha256 = "1ya8ivlcmnyyakdw3h9j9andqpy7f9vncbv1k2kfdkvsjg9kg53m";
 
   src = fetchFromGitHub {
       inherit rev;
