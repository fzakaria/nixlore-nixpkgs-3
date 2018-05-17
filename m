From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.20 -> 4.1.21
Date: Thu, 17 May 2018 11:17:39 +0000
Message-ID: <40656.c389832171@nixpkgs.nixlore.dev>
In-Reply-To: <40656@nixpkgs.nixlore.dev>
References: <40656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40656#issuecomment-389832171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40656&attempt_id=d08a1c64-80c4-4331-b46d-71487ce501a7)

Attempted: nsd

Partial log (click to expand)
```
./install-sh -c -m 644 nsd-control.8 /nix/store/6k36ypzway2klri32jr8qz7xlql3bdhn-nsd-4.1.21/share/man/man8/nsd-control.8
./install-sh -c -m 644 nsd.conf.5 /nix/store/6k36ypzway2klri32jr8qz7xlql3bdhn-nsd-4.1.21/share/man/man5/nsd.conf.5
post-installation fixup
gzipping man pages under /nix/store/6k36ypzway2klri32jr8qz7xlql3bdhn-nsd-4.1.21/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6k36ypzway2klri32jr8qz7xlql3bdhn-nsd-4.1.21/sbin
patching script interpreter paths in /nix/store/6k36ypzway2klri32jr8qz7xlql3bdhn-nsd-4.1.21
/nix/store/6k36ypzway2klri32jr8qz7xlql3bdhn-nsd-4.1.21/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
moving /nix/store/6k36ypzway2klri32jr8qz7xlql3bdhn-nsd-4.1.21/sbin/* to /nix/store/6k36ypzway2klri32jr8qz7xlql3bdhn-nsd-4.1.21/bin
/nix/store/6k36ypzway2klri32jr8qz7xlql3bdhn-nsd-4.1.21
```
