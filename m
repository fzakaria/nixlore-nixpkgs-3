From: "kayhide" <kayhide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zplug: init at 2.4.2.
Date: Sun, 08 Sep 2019 03:20:55 +0000
Message-ID: <66508.rc321990153@nixpkgs.nixlore.dev>
In-Reply-To: <66508.rc319922802@nixpkgs.nixlore.dev>
References: <66508@nixpkgs.nixlore.dev> <66508.rc319922802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66508#discussion_r321990153
X-GitHub-Login: kayhide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplug/default.nix b/pkgs/shells/zsh/zplug/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      ZPlug is a next-generation plugin manager for zsh.
> +
> +      To use zplug, add the following to your .zshrc:
> +
> +        export ZPLUG_HOME=$HOME/.zplug
> +        source $(nix-env -q --out-path zplug | cut -d ' ' -f 3)/opt/zplug/init.zsh
> +    '';
> +    homepage = https://zplug.sh/;

Got it!
