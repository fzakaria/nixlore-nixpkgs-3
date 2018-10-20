From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Sat, 20 Oct 2018 04:55:03 +0000
Message-ID: <48734.c431548811@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-431548811
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 19 Oct 2018 20:36:31 -0700, GrahamC of Borg <notifications@github.com> wrote:
>
> Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=63818019-f6f1-4e76-9bb0-f1acba42b048)
>
> Attempted: cairo
>
> Partial log (click to expand)

>
> ```
> building '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv'...
> /nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
> /nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
> /nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
> /nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
> /nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
> builder for '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv' failed with exit code 254
> cannot build derivation '/nix/store/g7rz97wj7p7vv63m0zvdhnay81b4wqjj-cairo-1.16.0.tar.xz.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/fy1is1h8q17lxkqwi8swqp6zdlfimksg-cairo-1.16.0.drv': 1 dependencies couldn't be built
> error: build of '/nix/store/fy1is1h8q17lxkqwi8swqp6zdlfimksg-cairo-1.16.0.drv' failed
> ```
>

Just noting the failure on Darwin appears to be unrelated.

>
>
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-431545138Non-text part: text/html
