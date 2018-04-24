From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcmanfm: 1.2.5 -> 1.3.0
Date: Tue, 24 Apr 2018 17:33:07 +0000
Message-ID: <39412.c384016484@nixpkgs.nixlore.dev>
In-Reply-To: <39412@nixpkgs.nixlore.dev>
References: <39412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39412#issuecomment-384016484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39412&attempt_id=281373c4-57c2-4f40-9475-9045f1d81a54)

Attempted: pcmanfm

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/8ikjzf035gflq3q6979nrx8a8k9qli45-pcmanfm-1.3.0/bin/pcmanfm
shrinking RPATHs of ELF executables and libraries in /nix/store/8ikjzf035gflq3q6979nrx8a8k9qli45-pcmanfm-1.3.0
shrinking /nix/store/8ikjzf035gflq3q6979nrx8a8k9qli45-pcmanfm-1.3.0/bin/.pcmanfm-wrapped
gzipping man pages under /nix/store/8ikjzf035gflq3q6979nrx8a8k9qli45-pcmanfm-1.3.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ikjzf035gflq3q6979nrx8a8k9qli45-pcmanfm-1.3.0/lib  /nix/store/8ikjzf035gflq3q6979nrx8a8k9qli45-pcmanfm-1.3.0/bin
patching script interpreter paths in /nix/store/8ikjzf035gflq3q6979nrx8a8k9qli45-pcmanfm-1.3.0
checking for references to /build in /nix/store/8ikjzf035gflq3q6979nrx8a8k9qli45-pcmanfm-1.3.0...
/nix/store/8ikjzf035gflq3q6979nrx8a8k9qli45-pcmanfm-1.3.0
```
