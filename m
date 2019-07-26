From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Correct dumb mistake
Date: Fri, 26 Jul 2019 18:34:03 +0000
Message-ID: <65431.patch.b151b71a6550@nixpkgs.nixlore.dev>
In-Reply-To: <65431@nixpkgs.nixlore.dev>
References: <65431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65431/commits/b151b71a65502f9f266c3348e4eecb020423fe2d
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61a51ef8fac4..ce577f8df2da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7040,7 +7040,7 @@ in
 
   zsh-powerlevel9k = callPackage ../shells/zsh/zsh-powerlevel9k { };
 
-  zsh-powerlevel10k = callPackage ../shells/zsh/zsh-powerlevel10zsh-powerlevel9k = callPackage ../shells/zsh/zsh-powerlevel9k { };zsh-powerlevel9k = callPackage ../shells/zsh/zsh-powerlevel9k { };zsh-powerlevel9k = callPackage ../shells/zsh/zsh-powerlevel9k { };k { };
+  zsh-powerlevel10k = callPackage ../shells/zsh/zsh-powerlevel10lk { };
 
   zsh-command-time = callPackage ../shells/zsh/zsh-command-time { };
 
