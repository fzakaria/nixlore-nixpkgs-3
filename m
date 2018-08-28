From: "Paul Seitz" <paul.m.seitz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nano: updated 'nixSyntaxHighlight'
Date: Tue, 28 Aug 2018 17:02:22 +0000
Message-ID: <45712.patch.9b30f324783f@nixpkgs.nixlore.dev>
In-Reply-To: <45712@nixpkgs.nixlore.dev>
References: <45712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45712/commits/9b30f324783f7e9daab717133fe8d6838c4e575c
X-GitHub-Login: seitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/nano/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/nano/default.nix b/pkgs/applications/editors/nano/default.nix
index 86134687ba31..64b8e48b2881 100644
--- a/pkgs/applications/editors/nano/default.nix
+++ b/pkgs/applications/editors/nano/default.nix
@@ -14,8 +14,8 @@ let
   nixSyntaxHighlight = fetchFromGitHub {
     owner = "seitz";
     repo = "nanonix";
-    rev = "17e0de65e1cbba3d6baa82deaefa853b41f5c161";
-    sha256 = "1g51h65i31andfs2fbp1v3vih9405iknqn11fzywjxji00kjqv5s";
+    rev = "7483fd8b79f1f3f2179dbbd46aa400df4320ba10";
+    sha256 = "10pv75kfrgnziz8sr83hdbb0c3klm2fmsdw3i5cpqqf5va1fzb8h";
   };
 
 in stdenv.mkDerivation rec {
