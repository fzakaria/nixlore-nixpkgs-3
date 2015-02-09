From: "Thor A. Hopland" <thorhop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Removed an unused entry
Date: Mon, 09 Feb 2015 00:19:01 +0000
Message-ID: <6249.patch.5284996610ab@nixpkgs.nixlore.dev>
In-Reply-To: <6249@nixpkgs.nixlore.dev>
References: <6249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6249/commits/5284996610ab333175d71394e5ed6c2352bfa1b3
X-GitHub-Login: thorhop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d82b075a336..82e86264c5d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11098,8 +11098,6 @@ let
 
   skype_call_recorder = callPackage ../applications/networking/instant-messengers/skype-call-recorder { };
 
-  slap = callPackage ../applications/editors/slap {};
-
   slmenu = callPackage ../applications/misc/slmenu {};
 
   slrn = callPackage ../applications/networking/newsreaders/slrn { };
