From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish: 5.2.1 -> 6.0.0
Date: Sun, 18 Mar 2018 21:17:08 +0000
Message-ID: <37345.c374048146@nixpkgs.nixlore.dev>
In-Reply-To: <37345@nixpkgs.nixlore.dev>
References: <37345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37345#issuecomment-374048146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37345&attempt_id=17e262e3-571c-4c86-b1de-8e0ac97e4ccd)

Attempted: varnish

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mzxf7h2mipjmg1ncqz9drxvnrz3gl6xk-varnish-6.0.0-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mzxf7h2mipjmg1ncqz9drxvnrz3gl6xk-varnish-6.0.0-dev/lib
patching script interpreter paths in /nix/store/mzxf7h2mipjmg1ncqz9drxvnrz3gl6xk-varnish-6.0.0-dev
checking for references to /tmp/nix-build-varnish-6.0.0.drv-0 in /nix/store/mzxf7h2mipjmg1ncqz9drxvnrz3gl6xk-varnish-6.0.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ab9c2qpwqdjga514r2r3vm980z58np7k-varnish-6.0.0-man
gzipping man pages under /nix/store/ab9c2qpwqdjga514r2r3vm980z58np7k-varnish-6.0.0-man/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ab9c2qpwqdjga514r2r3vm980z58np7k-varnish-6.0.0-man
checking for references to /tmp/nix-build-varnish-6.0.0.drv-0 in /nix/store/ab9c2qpwqdjga514r2r3vm980z58np7k-varnish-6.0.0-man...
```
