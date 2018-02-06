From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] augeas: 1.10.0 -> 1.10.1
Date: Tue, 06 Feb 2018 15:14:05 +0000
Message-ID: <34665.c363452730@nixpkgs.nixlore.dev>
In-Reply-To: <34665@nixpkgs.nixlore.dev>
References: <34665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34665#issuecomment-363452730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34665&attempt_id=3372d6e1-2b23-41bf-8b59-0495332eea4c)

Partial log (click to expand)
```
 /nix/store/pvwc2pkr54z8bnh65lmbrz0h5m3pzn2h-coreutils-8.29/bin/mkdir -p '/nix/store/7hpaz4saz7wqp5fd4iy303q08y5h7hpz-augeas-1.10.1/lib/pkgconfig'
 /nix/store/pvwc2pkr54z8bnh65lmbrz0h5m3pzn2h-coreutils-8.29/bin/install -c -m 644 augeas.pc '/nix/store/7hpaz4saz7wqp5fd4iy303q08y5h7hpz-augeas-1.10.1/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-augeas-1.10.1.drv-0/augeas-1.10.1'
make[1]: Leaving directory '/private/tmp/nix-build-augeas-1.10.1.drv-0/augeas-1.10.1'
post-installation fixup
gzipping man pages under /nix/store/7hpaz4saz7wqp5fd4iy303q08y5h7hpz-augeas-1.10.1/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7hpaz4saz7wqp5fd4iy303q08y5h7hpz-augeas-1.10.1/lib  /nix/store/7hpaz4saz7wqp5fd4iy303q08y5h7hpz-augeas-1.10.1/bin
patching script interpreter paths in /nix/store/7hpaz4saz7wqp5fd4iy303q08y5h7hpz-augeas-1.10.1
/nix/store/7hpaz4saz7wqp5fd4iy303q08y5h7hpz-augeas-1.10.1
```
