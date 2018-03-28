From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.v4l2loopback: 0.9.1 -> 0.11.0
Date: Wed, 28 Mar 2018 20:30:40 +0000
Message-ID: <38015.c377025730@nixpkgs.nixlore.dev>
In-Reply-To: <38015@nixpkgs.nixlore.dev>
References: <38015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38015#issuecomment-377025730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38015&attempt_id=3a635541-6ba0-4a10-864a-009bfdc69c18)

Attempted: linuxPackages.v4l2loopback

Partial log (click to expand)
```
  INSTALL /tmp/nix-build-v4l2loopback-0.11.0-4.14.30.drv-0/source/v4l2loopback.ko
  DEPMOD  4.14.30
make[1]: Leaving directory '/nix/store/xp92xwqmdl4sjpjln2gqz3rbvxqjq4dz-linux-4.14.30-dev/lib/modules/4.14.30/build'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zr67gykdsx56krxllfcsh6kldxlzc9lx-v4l2loopback-0.11.0-4.14.30
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zr67gykdsx56krxllfcsh6kldxlzc9lx-v4l2loopback-0.11.0-4.14.30/lib
patching script interpreter paths in /nix/store/zr67gykdsx56krxllfcsh6kldxlzc9lx-v4l2loopback-0.11.0-4.14.30
checking for references to /tmp/nix-build-v4l2loopback-0.11.0-4.14.30.drv-0 in /nix/store/zr67gykdsx56krxllfcsh6kldxlzc9lx-v4l2loopback-0.11.0-4.14.30...
/nix/store/zr67gykdsx56krxllfcsh6kldxlzc9lx-v4l2loopback-0.11.0-4.14.30
```
