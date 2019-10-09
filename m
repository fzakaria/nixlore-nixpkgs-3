From: "Eric Dallo" <ericdallo06@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Append 'unstable' to pname
Date: Wed, 09 Oct 2019 22:44:30 +0000
Message-ID: <70885.patch.f4293dbeac61@nixpkgs.nixlore.dev>
In-Reply-To: <70885@nixpkgs.nixlore.dev>
References: <70885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70885/commits/f4293dbeac614ffa4b0ae52e880d1a9c854aedf3
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Marek Mahut <marek.mahut@gmail.com>
---
 pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
index 6125e4062574..730c8cb8afa2 100644
--- a/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
+++ b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, which, substituteAll }:
 
 stdenv.mkDerivation rec {
-  pname = "srt-to-vtt-cl";
+  pname = "srt-to-vtt-cl-unstable";
   version = "2019-01-03";
 
   src = fetchFromGitHub {
