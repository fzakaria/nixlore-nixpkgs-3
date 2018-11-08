From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Thu, 08 Nov 2018 04:53:32 +0000
Message-ID: <17126.c436873068@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-436873068
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just hit by this. I spent quite some time trying to figure out how to enable ImageMagick to use the `Arial` font required by my software (which was a task by itself, because Linux font management still looks like purple magic to me).

Eventually I found out that on my Gentoo system (which works with Arial just fine) it's provided by `corefonts` package, but I failed to find it in NixOS by looking at https://nixos.org/nixos/packages.html, and only discovered it by a series of searches on github and in a local `nixpkgs` repository.

On top of this, https://nixos.org/nixos/options.html doesn't list `nixpkgs.config.allowUnfree`.
