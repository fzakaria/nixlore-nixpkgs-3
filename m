From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dnsdist: init module
Date: Sun, 18 Mar 2018 03:04:23 +0000
Message-ID: <37289.c373969343@nixpkgs.nixlore.dev>
In-Reply-To: <37289@nixpkgs.nixlore.dev>
References: <37289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37289#issuecomment-373969343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37289&attempt_id=d492d9fb-2262-45a2-84cc-d2d26b2fb098)

Attempted: dnsdist, powerdns

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/24mvm9p8d6vzcz8lb5fylswjp9wr24nc-dnsdist-1.2.1
shrinking /nix/store/24mvm9p8d6vzcz8lb5fylswjp9wr24nc-dnsdist-1.2.1/bin/dnsdist
gzipping man pages under /nix/store/24mvm9p8d6vzcz8lb5fylswjp9wr24nc-dnsdist-1.2.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/24mvm9p8d6vzcz8lb5fylswjp9wr24nc-dnsdist-1.2.1/lib  /nix/store/24mvm9p8d6vzcz8lb5fylswjp9wr24nc-dnsdist-1.2.1/bin
patching script interpreter paths in /nix/store/24mvm9p8d6vzcz8lb5fylswjp9wr24nc-dnsdist-1.2.1
checking for references to /build in /nix/store/24mvm9p8d6vzcz8lb5fylswjp9wr24nc-dnsdist-1.2.1...
/nix/store/24mvm9p8d6vzcz8lb5fylswjp9wr24nc-dnsdist-1.2.1
/nix/store/qf30lgdzn4xhysjfpbry2w0mg7f4k7ns-powerdns-4.1.1
```
