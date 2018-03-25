From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] compactor: init at 0.11.0
Date: Sun, 25 Mar 2018 12:41:48 +0000
Message-ID: <37680.c375967671@nixpkgs.nixlore.dev>
In-Reply-To: <37680@nixpkgs.nixlore.dev>
References: <37680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37680#issuecomment-375967671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37680&attempt_id=833ea9f8-d4d1-4d62-982b-271c740b1d8c)

Attempted: compactor

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1zsj1bmb65slsiknbki6k8ybvx8rd7mk-compactor-0.11.0
shrinking /nix/store/1zsj1bmb65slsiknbki6k8ybvx8rd7mk-compactor-0.11.0/bin/compactor
shrinking /nix/store/1zsj1bmb65slsiknbki6k8ybvx8rd7mk-compactor-0.11.0/bin/inspector
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1zsj1bmb65slsiknbki6k8ybvx8rd7mk-compactor-0.11.0/bin
patching script interpreter paths in /nix/store/1zsj1bmb65slsiknbki6k8ybvx8rd7mk-compactor-0.11.0
checking for references to /build in /nix/store/1zsj1bmb65slsiknbki6k8ybvx8rd7mk-compactor-0.11.0...
/nix/store/1zsj1bmb65slsiknbki6k8ybvx8rd7mk-compactor-0.11.0
```
