From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] Suggestin: root.cern.ch -> root.cern
Date: Thu, 04 Jul 2019 22:53:38 +0000
Message-ID: <64319.patch.44984c51481b@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/44984c51481be97f25edcd802b8e99f5b84690ad
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/interpreters/cling/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index b7fcdfc06428..8c45e4e0c6b5 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -18,7 +18,7 @@ let
     version = "0.7";
 
     src = fetchgit {
-      url = "http://root.cern.ch/git/clang.git";
+      url = "http://root.cern/git/clang.git";
       # This commit has the tag cling-0.7 so we use it, even though cpt.py
       # tries to use refs/tags/cling-patches-rrelease_50
       rev = "354b25b5d915ff3b1946479ad07f3f2768ea1621";
