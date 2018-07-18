From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playerctl: 0.6.0 -> 0.6.1
Date: Wed, 18 Jul 2018 16:09:21 +0000
Message-ID: <43743.c405986960@nixpkgs.nixlore.dev>
In-Reply-To: <43743@nixpkgs.nixlore.dev>
References: <43743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43743#issuecomment-405986960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43743&attempt_id=a851b99b-b548-4829-a20a-87ea473f86a9)

Attempted: playerctl

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-playerctl-0.6.1.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-playerctl-0.6.1.drv-0/source'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/rskxzq253ng1kaj04miqyl8m3yff8kwf-playerctl-0.6.1/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rskxzq253ng1kaj04miqyl8m3yff8kwf-playerctl-0.6.1/lib  /nix/store/rskxzq253ng1kaj04miqyl8m3yff8kwf-playerctl-0.6.1/bin
patching script interpreter paths in /nix/store/rskxzq253ng1kaj04miqyl8m3yff8kwf-playerctl-0.6.1
/nix/store/rskxzq253ng1kaj04miqyl8m3yff8kwf-playerctl-0.6.1
```
