From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcmciaUtils: 017 -> 018
Date: Wed, 21 Mar 2018 08:46:25 +0000
Message-ID: <37542.c374867337@nixpkgs.nixlore.dev>
In-Reply-To: <37542@nixpkgs.nixlore.dev>
References: <37542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37542#issuecomment-374867337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37542&attempt_id=5271fc1a-c3b4-415a-aec4-69e1c5e1cfbe)

Attempted: pcmciaUtils

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/59q5bhanqay7vh5bqk36dn2p2agidjci-pcmciautils-018
shrinking /nix/store/59q5bhanqay7vh5bqk36dn2p2agidjci-pcmciautils-018/lib/udev/pcmcia-socket-startup
shrinking /nix/store/59q5bhanqay7vh5bqk36dn2p2agidjci-pcmciautils-018/lib/udev/pcmcia-check-broken-cis
shrinking /nix/store/59q5bhanqay7vh5bqk36dn2p2agidjci-pcmciautils-018/sbin/pccardctl
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/59q5bhanqay7vh5bqk36dn2p2agidjci-pcmciautils-018/lib  /nix/store/59q5bhanqay7vh5bqk36dn2p2agidjci-pcmciautils-018/sbin
patching script interpreter paths in /nix/store/59q5bhanqay7vh5bqk36dn2p2agidjci-pcmciautils-018
checking for references to /build in /nix/store/59q5bhanqay7vh5bqk36dn2p2agidjci-pcmciautils-018...
moving /nix/store/59q5bhanqay7vh5bqk36dn2p2agidjci-pcmciautils-018/sbin/* to /nix/store/59q5bhanqay7vh5bqk36dn2p2agidjci-pcmciautils-018/bin
/nix/store/59q5bhanqay7vh5bqk36dn2p2agidjci-pcmciautils-018
```
