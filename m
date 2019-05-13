From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mruby: 2.0.0 -> 2.0.1
Date: Mon, 13 May 2019 22:10:10 +0000
Message-ID: <61418.rc283557948@nixpkgs.nixlore.dev>
In-Reply-To: <61418.patch.251c22ad10c2@nixpkgs.nixlore.dev>
References: <61418@nixpkgs.nixlore.dev> <61418.patch.251c22ad10c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61418#discussion_r283557948
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mruby/default.nix b/pkgs/development/compilers/mruby/default.nix
> @@ -1,18 +1,17 @@
> [...]
>      owner   = "mruby";
>      repo    = "mruby";
>      rev     = version;
> -    sha256  = "1r6w1asjshff43ymdwa6xmrkggza99mi2kw88k7ic6ag2j81hcj5";
> +    sha256  = "1zm2d5kj9fnfx8ifj8ysrrr838ipwmvz35byzjhprakrg64911p9";
>    };
>  
>    patches = [

I guess we can remove `patches` and empty lines to save 2 or 3 more SLOC but that's just my OCD speaking :nerd_face:
