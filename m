From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.10 -> 2.11.1
Date: Tue, 20 Mar 2018 11:32:42 +0000
Message-ID: <37434.c374565201@nixpkgs.nixlore.dev>
In-Reply-To: <37434@nixpkgs.nixlore.dev>
References: <37434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37434#issuecomment-374565201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37434&attempt_id=558ce801-57bc-4b7d-a7c7-f64ba8ec6d05)

Attempted: gqrx

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sln3zwj350idgxxl9ngqhvkr3sjdcyya-gqrx-2.11.1
shrinking /nix/store/sln3zwj350idgxxl9ngqhvkr3sjdcyya-gqrx-2.11.1/bin/gqrx
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sln3zwj350idgxxl9ngqhvkr3sjdcyya-gqrx-2.11.1/bin
patching script interpreter paths in /nix/store/sln3zwj350idgxxl9ngqhvkr3sjdcyya-gqrx-2.11.1
checking for references to /build in /nix/store/sln3zwj350idgxxl9ngqhvkr3sjdcyya-gqrx-2.11.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/sln3zwj350idgxxl9ngqhvkr3sjdcyya-gqrx-2.11.1
```
