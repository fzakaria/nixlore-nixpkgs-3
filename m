From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcmciaUtils: 017 -> 018
Date: Wed, 21 Mar 2018 08:46:29 +0000
Message-ID: <37542.c374867353@nixpkgs.nixlore.dev>
In-Reply-To: <37542@nixpkgs.nixlore.dev>
References: <37542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37542#issuecomment-374867353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37542&attempt_id=7be52e1b-74d0-426a-8a5c-aff62e877a4c)

Attempted: pcmciaUtils

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d7b3p8gcfc0qmfmi5rz3igycjbllkpgq-pcmciautils-018
shrinking /nix/store/d7b3p8gcfc0qmfmi5rz3igycjbllkpgq-pcmciautils-018/lib/udev/pcmcia-check-broken-cis
shrinking /nix/store/d7b3p8gcfc0qmfmi5rz3igycjbllkpgq-pcmciautils-018/lib/udev/pcmcia-socket-startup
shrinking /nix/store/d7b3p8gcfc0qmfmi5rz3igycjbllkpgq-pcmciautils-018/sbin/pccardctl
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d7b3p8gcfc0qmfmi5rz3igycjbllkpgq-pcmciautils-018/lib  /nix/store/d7b3p8gcfc0qmfmi5rz3igycjbllkpgq-pcmciautils-018/sbin
patching script interpreter paths in /nix/store/d7b3p8gcfc0qmfmi5rz3igycjbllkpgq-pcmciautils-018
checking for references to /tmp/nix-build-pcmciautils-018.drv-0 in /nix/store/d7b3p8gcfc0qmfmi5rz3igycjbllkpgq-pcmciautils-018...
moving /nix/store/d7b3p8gcfc0qmfmi5rz3igycjbllkpgq-pcmciautils-018/sbin/* to /nix/store/d7b3p8gcfc0qmfmi5rz3igycjbllkpgq-pcmciautils-018/bin
```
