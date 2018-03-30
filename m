From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idnkit: 1.0 -> 2.3
Date: Fri, 30 Mar 2018 00:44:42 +0000
Message-ID: <38092.c377413847@nixpkgs.nixlore.dev>
In-Reply-To: <38092@nixpkgs.nixlore.dev>
References: <38092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38092#issuecomment-377413847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38092&attempt_id=608ef990-329e-4477-b768-6b717175293a)

Attempted: idnkit

Partial log (click to expand)
```
shrinking /nix/store/i6jnwdj4yjd07jpr0v9alrvprv06qm39-idnkit-2.3/lib/libidnkitlite.so.2.0.3
shrinking /nix/store/i6jnwdj4yjd07jpr0v9alrvprv06qm39-idnkit-2.3/bin/idncheck
shrinking /nix/store/i6jnwdj4yjd07jpr0v9alrvprv06qm39-idnkit-2.3/bin/idncmp
shrinking /nix/store/i6jnwdj4yjd07jpr0v9alrvprv06qm39-idnkit-2.3/bin/idnconv2
gzipping man pages under /nix/store/i6jnwdj4yjd07jpr0v9alrvprv06qm39-idnkit-2.3/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i6jnwdj4yjd07jpr0v9alrvprv06qm39-idnkit-2.3/lib  /nix/store/i6jnwdj4yjd07jpr0v9alrvprv06qm39-idnkit-2.3/bin
patching script interpreter paths in /nix/store/i6jnwdj4yjd07jpr0v9alrvprv06qm39-idnkit-2.3
/nix/store/i6jnwdj4yjd07jpr0v9alrvprv06qm39-idnkit-2.3/bin/idnslookup2: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/i6jnwdj4yjd07jpr0v9alrvprv06qm39-idnkit-2.3...
```
