From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [moderncv-1.0] cannot build, bad sha256 hash
Date: Sat, 04 Aug 2012 22:42:53 +0000
Message-ID: <84.c7506103@nixpkgs.nixlore.dev>
In-Reply-To: <84@nixpkgs.nixlore.dev>
References: <84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84#issuecomment-7506103
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

j4
reply@reply.github.com
writes:

This should be fixed now. moderncv replaces old versions with new
versions on the server, without indicating so with a version number.
I upgraded to 1.1.1 and adjusted the hash.

> When I want to install _texlive-full_ I have this message.
> 
> ```
> [ja@spof:~/src/nixpkgs/pkgs]$ nix-env -i texlive-full
> ```
> 
> ```
> output path `/nix/store/xp86a90jlh6h7937v7a79k7k82224s68-moderncv.zip'
> should have sha256 hash
> a37022029c1928c0eebaad01b48706a0bb0e6fc907b2dd590e67728b87d6007b',
> instead has
> cd69470a01c5cb73fd92253555bf6ab565d42dc7b25ed9231567fbb803f7364f'
> cannot build derivation
> /nix/store/jjsjy99jprp81ghyrkkji5lp8vxf2d14-moderncv-1.0.drv': 1
> dependencies couldn't be built
> killing process 8744
> cannot build derivation
> /nix/store/zrilimmlhrmv9qyxg6ihb5vvz4cbmbp4-TeXLive-linkdir.drv': 1
> dependencies couldn't be built
> error: build of `/nix/store/zrilimmlhrmv9qyxg6ihb5vvz4cbmbp4-TeXLive-linkdir.drv' failed
> ```
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/84
