From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update my packages
Date: Thu, 05 Apr 2018 10:26:41 +0000
Message-ID: <38456.c378890505@nixpkgs.nixlore.dev>
In-Reply-To: <38456@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456#issuecomment-378890505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38456&attempt_id=be1edb6f-18ed-406d-9466-4bde64c569ab)

Attempted: fava

Partial log (click to expand)
```
Installing collected packages: fava
Successfully installed fava-1.7
/tmp/nix-build-fava-1.7.drv-0/fava-1.7
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bwmyrpw7qzkg343g7i6nnqjqvaksz81b-fava-1.7
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bwmyrpw7qzkg343g7i6nnqjqvaksz81b-fava-1.7/lib  /nix/store/bwmyrpw7qzkg343g7i6nnqjqvaksz81b-fava-1.7/bin
patching script interpreter paths in /nix/store/bwmyrpw7qzkg343g7i6nnqjqvaksz81b-fava-1.7
checking for references to /tmp/nix-build-fava-1.7.drv-0 in /nix/store/bwmyrpw7qzkg343g7i6nnqjqvaksz81b-fava-1.7...
wrapping `/nix/store/bwmyrpw7qzkg343g7i6nnqjqvaksz81b-fava-1.7/bin/fava'...
```
