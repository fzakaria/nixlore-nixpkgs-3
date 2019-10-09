From: "Eric Dallo" <ericdallo06@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Fix version
Date: Wed, 09 Oct 2019 22:44:31 +0000
Message-ID: <70885.patch.554af19f3a95@nixpkgs.nixlore.dev>
In-Reply-To: <70885@nixpkgs.nixlore.dev>
References: <70885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70885/commits/554af19f3a951923e747eb7a76789c917838d006
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
index 730c8cb8afa2..6ddef85df033 100644
--- a/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
+++ b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
@@ -1,8 +1,8 @@
 { stdenv, fetchFromGitHub, which, substituteAll }:
 
 stdenv.mkDerivation rec {
-  pname = "srt-to-vtt-cl-unstable";
-  version = "2019-01-03";
+  pname = "srt-to-vtt-cl";
+  version = "unstable-2019-01-03";
 
   src = fetchFromGitHub {
     owner = "nwoltman";
