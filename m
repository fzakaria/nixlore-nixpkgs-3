From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Fri, 30 Nov 2018 01:38:08 +0000
Message-ID: <50212.c443059289@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-443059289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=afc1c03b-7c86-4cb0-a848-867eb06c40d6)

Attempted: qemu, talloc

Partial log (click to expand)
```
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
cannot link '/nix/store/.links/1l5qq55ff1z51vg9xhfwn6z0cjz5vdvg40fz1675js55impf4krq' to '/nix/store/90rf7n73slqy9db4ly797qh5psfzwgl0-qemu-3.0.0/bin/qemu-ppc64': No space left on device
/nix/store/90rf7n73slqy9db4ly797qh5psfzwgl0-qemu-3.0.0
/nix/store/n56ax0ynjv31k0bxv46las6dmvgfg9ls-talloc-2.1.14
```
