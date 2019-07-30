From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura doesn't build if synctexSupport is set
Date: Tue, 30 Jul 2019 17:45:22 +0000
Message-ID: <65553.c516521845@nixpkgs.nixlore.dev>
In-Reply-To: <65553@nixpkgs.nixlore.dev>
References: <65553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65553#issuecomment-516521845
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj
I just checked on another x86_64-linux NixOS system that `zathura` evaluates to `/nix/store/m2gs7y1m7jj58h837lz7vi2cmqwxs4ji-zathura-with-plugins-0.4.3.drv` on 3e17fe45223a3734971c8da5a68e4dbe3ebc2c2e . If the command is correct then there must be an override or an overlay in `~/.nixpkgs` or `~/.config/nixpgs` that affects the derivation.
