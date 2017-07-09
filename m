From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Jenkinsfile-vim-syntax: init
Date: Sun, 09 Jul 2017 16:17:16 +0000
Message-ID: <27232.rc126309026@nixpkgs.nixlore.dev>
In-Reply-To: <27232.patch.6152f4af263f@nixpkgs.nixlore.dev>
References: <27232@nixpkgs.nixlore.dev> <27232.patch.6152f4af263f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27232#discussion_r126309026
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -1328,33 +1339,22 @@ rec {
> [...]
> -      rev = "a52b155f6cc2f401afb04f865b2198d47b393ddd";
> -      sha256 = "1a0j1k3bm9mp9d622m4kh5n9r2q4330kd0n3n9n60kmy3bnpa5w1";
> -    };
> -    dependencies = [];
> -
> -  };
> -
> -  deoplete-rust = buildVimPluginFrom2Nix { # created by nix#NixDerivation

seems that somebody forgot to add this to the name list.
