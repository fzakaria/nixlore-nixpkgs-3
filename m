From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-autoenv: init at 2017-12-16
Date: Tue, 13 Feb 2018 23:06:20 +0000
Message-ID: <34932.rc168031995@nixpkgs.nixlore.dev>
In-Reply-To: <34932.patch.216263c8f871@nixpkgs.nixlore.dev>
References: <34932@nixpkgs.nixlore.dev> <34932.patch.216263c8f871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34932#discussion_r168031995
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zsh-autoenv/default.nix b/pkgs/tools/misc/zsh-autoenv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    # Run this script to find the fzf shared folder where all the shell
> +    # integration scripts are living.
> +    echo $out/share/zsh-autoenv
> +    SCRIPT
> +    chmod +x $out/bin/zsh-autoenv-share
> +  '';
> +  meta = {
> +    description = "zsh-autoenv automatically sources whitelisted .autoenv.zsh files";

Please remove the package name from the short description.
