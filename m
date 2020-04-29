From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmux: remove unnecessary outputs declaration
Date: Wed, 29 Apr 2020 08:24:39 +0000
Message-ID: <86296.patch.249fc42319fb@nixpkgs.nixlore.dev>
In-Reply-To: <86296@nixpkgs.nixlore.dev>
References: <86296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86296/commits/249fc42319fbd653087a182a46379001b155d28f
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmux/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
index 52fda0194b69..dc35c458b335 100644
--- a/pkgs/tools/misc/tmux/default.nix
+++ b/pkgs/tools/misc/tmux/default.nix
@@ -23,8 +23,6 @@ stdenv.mkDerivation rec {
   pname = "tmux";
   version = "3.1";
 
-  outputs = [ "out" ];
-
   src = fetchFromGitHub {
     owner = "tmux";
     repo = "tmux";
