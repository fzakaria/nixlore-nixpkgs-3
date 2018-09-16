From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-tsx: init at 2017-03-16
Date: Sun, 16 Sep 2018 16:01:11 +0000
Message-ID: <46728.rc217919141@nixpkgs.nixlore.dev>
In-Reply-To: <46728.rc217906261@nixpkgs.nixlore.dev>
References: <46728@nixpkgs.nixlore.dev> <46728.rc217906261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46728#discussion_r217919141
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -375,17 +375,6 @@
>      };
>    };
>  
> -  deoplete-jedi = buildVimPluginFrom2Nix {

fixed in https://github.com/NixOS/nixpkgs/compare/d499b7d82110...dec78a23d100
