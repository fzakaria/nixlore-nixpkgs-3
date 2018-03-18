From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spaceFM: 1.0.5 -> 1.0.6
Date: Sun, 18 Mar 2018 19:24:27 +0000
Message-ID: <37338.c374037059@nixpkgs.nixlore.dev>
In-Reply-To: <37338@nixpkgs.nixlore.dev>
References: <37338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37338#issuecomment-374037059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37338&attempt_id=e0befdc3-415f-433c-878c-3a1d712ed568)

Attempted: spaceFM

Partial log (click to expand)
```
shrinking /nix/store/z6nc870xk4bqa53xjanl1xssvmyz4jj0-spacefm-1.0.6/bin/spacefm
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z6nc870xk4bqa53xjanl1xssvmyz4jj0-spacefm-1.0.6/bin
patching script interpreter paths in /nix/store/z6nc870xk4bqa53xjanl1xssvmyz4jj0-spacefm-1.0.6
/nix/store/z6nc870xk4bqa53xjanl1xssvmyz4jj0-spacefm-1.0.6/bin/spacefm-installer: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/z6nc870xk4bqa53xjanl1xssvmyz4jj0-spacefm-1.0.6...
Wrapping program /nix/store/z6nc870xk4bqa53xjanl1xssvmyz4jj0-spacefm-1.0.6/bin/spacefm-auth
Wrapping program /nix/store/z6nc870xk4bqa53xjanl1xssvmyz4jj0-spacefm-1.0.6/bin/spacefm
Wrapping program /nix/store/z6nc870xk4bqa53xjanl1xssvmyz4jj0-spacefm-1.0.6/bin/spacefm-installer
/nix/store/z6nc870xk4bqa53xjanl1xssvmyz4jj0-spacefm-1.0.6
```
