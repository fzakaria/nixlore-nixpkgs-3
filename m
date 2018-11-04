From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add jedi-vim
Date: Sun, 04 Nov 2018 13:26:58 +0000
Message-ID: <49592.rc230588816@nixpkgs.nixlore.dev>
In-Reply-To: <49592.patch.da0db2102917@nixpkgs.nixlore.dev>
References: <49592@nixpkgs.nixlore.dev> <49592.patch.da0db2102917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49592#discussion_r230588816
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -334,4 +334,15 @@ with generated;
> [...]
> +    # checking for python3 support in vim would be neat, too, but nobody else seems to care
> +    buildInputs = [ python3Packages.jedi ];
> +    meta = {
> +      description = "code-completion for python using python-jedi";
> +      license = stdenv.lib.licenses.mit;
> +  };
> +  });
> +

those few newlines here still look a bit odd compared to what the other plugins have there.
