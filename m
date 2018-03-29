From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysvinit: 2.88dsf -> 2.89
Date: Thu, 29 Mar 2018 15:51:35 +0000
Message-ID: <38047.c377281027@nixpkgs.nixlore.dev>
In-Reply-To: <38047@nixpkgs.nixlore.dev>
References: <38047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38047#issuecomment-377281027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38047&attempt_id=8af0c97a-e85b-4f1b-a684-f4eee8140402)

Attempted: sysvinit

Partial log (click to expand)
```
shrinking /nix/store/dh414vamczypw1flpz5ajgc8hz21yq6w-sysvinit-2.89/bin/utmpdump
shrinking /nix/store/dh414vamczypw1flpz5ajgc8hz21yq6w-sysvinit-2.89/bin/mesg
shrinking /nix/store/dh414vamczypw1flpz5ajgc8hz21yq6w-sysvinit-2.89/bin/last
gzipping man pages under /nix/store/dh414vamczypw1flpz5ajgc8hz21yq6w-sysvinit-2.89/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dh414vamczypw1flpz5ajgc8hz21yq6w-sysvinit-2.89/bin  /nix/store/dh414vamczypw1flpz5ajgc8hz21yq6w-sysvinit-2.89/sbin
patching script interpreter paths in /nix/store/dh414vamczypw1flpz5ajgc8hz21yq6w-sysvinit-2.89
checking for references to /build in /nix/store/dh414vamczypw1flpz5ajgc8hz21yq6w-sysvinit-2.89...
moving /nix/store/dh414vamczypw1flpz5ajgc8hz21yq6w-sysvinit-2.89/sbin/* to /nix/store/dh414vamczypw1flpz5ajgc8hz21yq6w-sysvinit-2.89/bin
/nix/store/dh414vamczypw1flpz5ajgc8hz21yq6w-sysvinit-2.89
```
