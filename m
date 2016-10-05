From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 4.3 -> 4.4
Date: Wed, 05 Oct 2016 22:52:03 +0000
Message-ID: <18676.rc82087985@nixpkgs.nixlore.dev>
In-Reply-To: <18676.patch.4a674282e525@nixpkgs.nixlore.dev>
References: <18676@nixpkgs.nixlore.dev> <18676.patch.4a674282e525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18676#discussion_r82087985
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/default.nix b/pkgs/shells/bash/default.nix
> @@ -4,11 +4,11 @@ assert interactive -> readline != null;
> [...]
> -  version = "4.3";
> +  version = "4.4";
>    realName = "bash-${version}";
> -  shortName = "bash43";
> +  shortName = "bash44";
>    baseConfigureFlags = if interactive then "--with-installed-readline" else "--disable-readline";
> -  sha256 = "1m14s1f61mf6bijfibcjm9y6pkyvz6gibyl8p4hxq90fisi8gimg";
> +  sha256 = "1jyz6snd63xjn6skk7za6psgidsd53k05cr3lksqybi0q6936syq";

there are cygwin patches for 4.3 below... I think they probably no longer apply. Do we take care of this port?
