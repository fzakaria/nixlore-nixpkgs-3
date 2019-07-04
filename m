From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] Suggestion: switch from github to root.cern
Date: Thu, 04 Jul 2019 22:53:39 +0000
Message-ID: <64319.patch.ec80d14f4dd9@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/ec80d14f4dd97e831b6bb574c71d7d97b6e82177
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/interpreters/cling/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index 8c45e4e0c6b5..44650f442aa8 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -27,7 +27,7 @@ let
     };
 
     clingSrc = fetchgit {
-      url = "https://github.com/root-project/cling.git";
+      url = "http://root.cern/git/cling.git";
       rev = "70163975eee5a76b45a1ca4016bfafebc9b57e07";
       sha256 = "1mv2fhk857kp5rq714bq49iv7gy9fgdwibydj5wy1kq2m3sf3ysi";
     };
