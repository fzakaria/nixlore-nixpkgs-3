From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: 1.5.1 -> 1.5.3
Date: Sat, 08 Oct 2016 22:35:18 +0000
Message-ID: <19368.rc82510892@nixpkgs.nixlore.dev>
In-Reply-To: <19368.rc82510278@nixpkgs.nixlore.dev>
References: <19368@nixpkgs.nixlore.dev> <19368.rc82510278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19368#discussion_r82510892
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -18,11 +18,11 @@ assert enableTk -> (tcl != null)
> [...]
>    name = "matplotlib-${version}";
> -  version = "1.5.1";
> +  version = "1.5.3";
>  
>    src = fetchurl {
>      url = "mirror://pypi/m/matplotlib/${name}.tar.gz";
> -    sha256 = "3ab8d968eac602145642d0db63dd8d67c85e9a5444ce0e2ecb2a8fedc7224d40";
> +    sha256 = "1g7bhr6v3wdxyx29rfxgf57l9w19s79cdlpyi0h4y0c5ywwxr9d0";

I think it is possible to use a truncated hash or something. I have noticed this before. Never investigated what is really going on...
