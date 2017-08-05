From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grml-zsh-config: 0.12.4 -> 0.14.2
Date: Sat, 05 Aug 2017 14:02:49 +0000
Message-ID: <27961.rc131522525@nixpkgs.nixlore.dev>
In-Reply-To: <27961.patch.a1d0012c2469@nixpkgs.nixlore.dev>
References: <27961@nixpkgs.nixlore.dev> <27961.patch.a1d0012c2469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27961#discussion_r131522525
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/grml-zsh-config/default.nix b/pkgs/shells/grml-zsh-config/default.nix
> @@ -33,6 +35,6 @@ stdenv.mkDerivation rec {
>      homepage = http://grml.org/zsh/;
>      license = licenses.gpl2;
>      platforms = platforms.linux;
> -    maintainers = [ maintainers.msteen ];
> +    maintainers = with maintainters; [ msteen rvolosatovs ];

`maintainers`
