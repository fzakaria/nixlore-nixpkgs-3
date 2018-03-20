From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jags: 4.1.0 -> 4.3.0
Date: Tue, 20 Mar 2018 14:52:58 +0000
Message-ID: <37454.c374627034@nixpkgs.nixlore.dev>
In-Reply-To: <37454@nixpkgs.nixlore.dev>
References: <37454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37454#issuecomment-374627034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37454&attempt_id=b2a1d9a5-d941-402f-bf7c-87c628312cd6)

Attempted: jags

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-JAGS-4.3.0.drv-0/JAGS-4.3.0'
make[1]: Leaving directory '/private/tmp/nix-build-JAGS-4.3.0.drv-0/JAGS-4.3.0'
post-installation fixup
gzipping man pages under /nix/store/aw897502z5bcn6dw6rp7jca90flfrjab-JAGS-4.3.0/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/aw897502z5bcn6dw6rp7jca90flfrjab-JAGS-4.3.0/lib  /nix/store/aw897502z5bcn6dw6rp7jca90flfrjab-JAGS-4.3.0/libexec  /nix/store/aw897502z5bcn6dw6rp7jca90flfrjab-JAGS-4.3.0/bin
patching script interpreter paths in /nix/store/aw897502z5bcn6dw6rp7jca90flfrjab-JAGS-4.3.0
/nix/store/aw897502z5bcn6dw6rp7jca90flfrjab-JAGS-4.3.0/bin/jags: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
```
