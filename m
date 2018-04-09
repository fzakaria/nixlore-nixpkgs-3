From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krakenx: init at 0.0.1
Date: Mon, 09 Apr 2018 16:48:18 +0000
Message-ID: <38021.c379818474@nixpkgs.nixlore.dev>
In-Reply-To: <38021@nixpkgs.nixlore.dev>
References: <38021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38021#issuecomment-379818474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38021&attempt_id=8cba18de-bf1a-4aa8-8202-381130122dd7)

Attempted: krakenx

Partial log (click to expand)
```
Successfully installed krakenx-0.0.1
/tmp/nix-build-krakenx-0.0.1.drv-0/krakenx-0.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qvwpkqa6g8hjcixc4qhfy6ybljv8h7z0-krakenx-0.0.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qvwpkqa6g8hjcixc4qhfy6ybljv8h7z0-krakenx-0.0.1/lib  /nix/store/qvwpkqa6g8hjcixc4qhfy6ybljv8h7z0-krakenx-0.0.1/bin
patching script interpreter paths in /nix/store/qvwpkqa6g8hjcixc4qhfy6ybljv8h7z0-krakenx-0.0.1
checking for references to /tmp/nix-build-krakenx-0.0.1.drv-0 in /nix/store/qvwpkqa6g8hjcixc4qhfy6ybljv8h7z0-krakenx-0.0.1...
wrapping `/nix/store/qvwpkqa6g8hjcixc4qhfy6ybljv8h7z0-krakenx-0.0.1/bin/colctl'...
/nix/store/qvwpkqa6g8hjcixc4qhfy6ybljv8h7z0-krakenx-0.0.1
```
