From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 0.18.1 -> 1.0.0
Date: Sun, 18 Mar 2018 05:48:50 +0000
Message-ID: <37299.c373974736@nixpkgs.nixlore.dev>
In-Reply-To: <37299@nixpkgs.nixlore.dev>
References: <37299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37299#issuecomment-373974736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37299&attempt_id=27a007f8-051f-45d3-8479-953bd7975613)

Attempted: fwup

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-fwup-1.0.0.drv-0/source'
make[1]: Leaving directory '/tmp/nix-build-fwup-1.0.0.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1w5mk97wzbp6xdwj0phwmdr0z7rfc1nf-fwup-1.0.0
shrinking /nix/store/1w5mk97wzbp6xdwj0phwmdr0z7rfc1nf-fwup-1.0.0/bin/fwup
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1w5mk97wzbp6xdwj0phwmdr0z7rfc1nf-fwup-1.0.0/bin
patching script interpreter paths in /nix/store/1w5mk97wzbp6xdwj0phwmdr0z7rfc1nf-fwup-1.0.0
checking for references to /tmp/nix-build-fwup-1.0.0.drv-0 in /nix/store/1w5mk97wzbp6xdwj0phwmdr0z7rfc1nf-fwup-1.0.0...
/nix/store/1w5mk97wzbp6xdwj0phwmdr0z7rfc1nf-fwup-1.0.0
```
