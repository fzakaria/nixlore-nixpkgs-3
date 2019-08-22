From: "Will Dietz" <github@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcbor: prepend version with 'unstable-' per policy
Date: Thu, 22 Aug 2019 19:11:15 +0000
Message-ID: <67289.patch.063b61933825@nixpkgs.nixlore.dev>
In-Reply-To: <67289@nixpkgs.nixlore.dev>
References: <67289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67289/commits/063b61933825f4839a8b16f6ec16ee4f48654f25
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per reviewer suggestion, thanks!

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/libraries/libcbor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libcbor/default.nix b/pkgs/development/libraries/libcbor/default.nix
index 105b1f43aec1..4d56c0f1403b 100644
--- a/pkgs/development/libraries/libcbor/default.nix
+++ b/pkgs/development/libraries/libcbor/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libcbor";
-  version = "2019-07-25";
+  version = "unstable-2019-07-25";
 
   src = fetchFromGitHub {
     owner = "PJK";
