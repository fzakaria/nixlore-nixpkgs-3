From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zsh-command-time: init at 2017-05-09
Date: Sun, 26 Nov 2017 23:25:36 +0000
Message-ID: <32083.rc153085955@nixpkgs.nixlore.dev>
In-Reply-To: <32083.patch.ed2d7c089ab0@nixpkgs.nixlore.dev>
References: <32083@nixpkgs.nixlore.dev> <32083.patch.ed2d7c089ab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32083#discussion_r153085955
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh-command-time/default.nix b/pkgs/shells/zsh-command-time/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +#   programs.zsh.interactiveShellInit = ''
> +#     source ${pkgs.zsh-command-time}/share/zsh-command-time/command-time.plugin.zsh
> +#     ZSH_COMMAND_TIME_MIN_SECONDS=3
> +#     ZSH_COMMAND_TIME_ECHO=1
> +#   '';
> +
> +stdenv.mkDerivation rec {
> +  version = "rev-2111361";

Please use date as version number here.
