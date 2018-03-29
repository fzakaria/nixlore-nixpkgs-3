From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oidentd: 2.0.8 -> 2.2.2
Date: Thu, 29 Mar 2018 19:29:35 +0000
Message-ID: <38064.c377346422@nixpkgs.nixlore.dev>
In-Reply-To: <38064@nixpkgs.nixlore.dev>
References: <38064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38064#issuecomment-377346422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38064&attempt_id=fa9e784f-83f8-4743-8250-0c39ff41223a)

Attempted: oidentd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/19rf4km35iddw3nbslr0nak3va625620-oidentd-2.2.2
shrinking /nix/store/19rf4km35iddw3nbslr0nak3va625620-oidentd-2.2.2/sbin/oidentd
gzipping man pages under /nix/store/19rf4km35iddw3nbslr0nak3va625620-oidentd-2.2.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/19rf4km35iddw3nbslr0nak3va625620-oidentd-2.2.2/sbin
patching script interpreter paths in /nix/store/19rf4km35iddw3nbslr0nak3va625620-oidentd-2.2.2
checking for references to /tmp/nix-build-oidentd-2.2.2.drv-0 in /nix/store/19rf4km35iddw3nbslr0nak3va625620-oidentd-2.2.2...
moving /nix/store/19rf4km35iddw3nbslr0nak3va625620-oidentd-2.2.2/sbin/* to /nix/store/19rf4km35iddw3nbslr0nak3va625620-oidentd-2.2.2/bin
/nix/store/19rf4km35iddw3nbslr0nak3va625620-oidentd-2.2.2
```
