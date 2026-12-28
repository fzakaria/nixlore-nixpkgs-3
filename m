From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopher: 3.0.19 -> 4.0.0
Date: Mon, 28 Dec 2026 23:33:58 +0000
Message-ID: <608724.patch.7705e5066e17@nixpkgs.nixlore.dev>
In-Reply-To: <608724@nixpkgs.nixlore.dev>
References: <608724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608724/commits/7705e5066e1715f0420e6a932e711b62dd4056bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gopher/package.nix b/pkgs/by-name/go/gopher/package.nix
index 3e34fbcad6b8..a3f76d4c752e 100644
--- a/pkgs/by-name/go/gopher/package.nix
+++ b/pkgs/by-name/go/gopher/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gopher";
-  version = "3.0.19";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "jgoerzen";
     repo = "gopher";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-8J63TnC3Yq7+64PPLrlPEueMa9D/eWkPsb08t1+rPAA=";
+    hash = "sha256-Hgo6I7Wz49SKQ1QM3CvpNF+gi+O4XNxi8NHlXlp3d9o=";
   };
 
   buildInputs = [ ncurses ];
