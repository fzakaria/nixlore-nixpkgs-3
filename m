From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .editorconfig: various
Date: Wed, 20 May 2020 13:57:30 +0000
Message-ID: <88431.rc428033280@nixpkgs.nixlore.dev>
In-Reply-To: <88431.patch.54f4bb44427d@nixpkgs.nixlore.dev>
References: <88431@nixpkgs.nixlore.dev> <88431.patch.54f4bb44427d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88431#discussion_r428033280
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -34,3 +34,9 @@ indent_size = 2
>  # Match perl/python/shell scripts, set indent width of four
>  [*.{pl,py,sh}]
>  indent_size = 4
> +
> +# Disable for auto-generated hackage2nix file
> +[pkgs/development/haskell-modules/hackage-packages.nix]

While you are at it, maybe also check if we need to add `pkgs/development/node-packages/node-packages-v*.nix`
