From: "MaikKlein" <MaikKlein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Wed, 26 Apr 2017 18:31:17 +0000
Message-ID: <17126.c297500988@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-297500988
X-GitHub-Login: MaikKlein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was really confusing for me.

I know that I enabled  `nixpkgs.config.allowUnfree = true;` in my `configuartion.nix` but I was unable to find packages with `nix-env -qa`.

I was almost convinced that nixos was broken. Also allowUnfree is not in https://nixos.org/nixos/options.html
