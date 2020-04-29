From: "Ingo Blechschmidt" <iblech@speicherleck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tmux: install manpages
Date: Wed, 29 Apr 2020 08:24:38 +0000
Message-ID: <86296.patch.80e8b2853cd6@nixpkgs.nixlore.dev>
In-Reply-To: <86296@nixpkgs.nixlore.dev>
References: <86296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86296/commits/80e8b2853cd6178c2484f4a0b91cb4549925b143
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmux/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
index c8b7dadf44dc..52fda0194b69 100644
--- a/pkgs/tools/misc/tmux/default.nix
+++ b/pkgs/tools/misc/tmux/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   pname = "tmux";
   version = "3.1";
 
-  outputs = [ "out" "man" ];
+  outputs = [ "out" ];
 
   src = fetchFromGitHub {
     owner = "tmux";
