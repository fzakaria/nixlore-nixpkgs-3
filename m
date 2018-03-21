From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc_2: 2.0.20171212 -> 2.0.20180222
Date: Wed, 21 Mar 2018 01:29:00 +0000
Message-ID: <37511.c374811180@nixpkgs.nixlore.dev>
In-Reply-To: <37511@nixpkgs.nixlore.dev>
References: <37511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37511#issuecomment-374811180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37511&attempt_id=f449a944-4ed5-4252-a10e-84c9fd20909f)

Attempted: miniupnpc_2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/akl3iiz899jl683calinfyf1wfgfl6a2-miniupnpc-2.0.20180222
shrinking /nix/store/akl3iiz899jl683calinfyf1wfgfl6a2-miniupnpc-2.0.20180222/bin/upnpc
shrinking /nix/store/akl3iiz899jl683calinfyf1wfgfl6a2-miniupnpc-2.0.20180222/lib/libminiupnpc.so.16
gzipping man pages under /nix/store/akl3iiz899jl683calinfyf1wfgfl6a2-miniupnpc-2.0.20180222/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/akl3iiz899jl683calinfyf1wfgfl6a2-miniupnpc-2.0.20180222/lib  /nix/store/akl3iiz899jl683calinfyf1wfgfl6a2-miniupnpc-2.0.20180222/bin
patching script interpreter paths in /nix/store/akl3iiz899jl683calinfyf1wfgfl6a2-miniupnpc-2.0.20180222
/nix/store/akl3iiz899jl683calinfyf1wfgfl6a2-miniupnpc-2.0.20180222/bin/external-ip: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/akl3iiz899jl683calinfyf1wfgfl6a2-miniupnpc-2.0.20180222...
/nix/store/akl3iiz899jl683calinfyf1wfgfl6a2-miniupnpc-2.0.20180222
```
