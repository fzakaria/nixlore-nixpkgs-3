From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 5.14.9 -> 5.15.0
Date: Sat, 07 Apr 2018 16:04:17 +0000
Message-ID: <38554.c379480087@nixpkgs.nixlore.dev>
In-Reply-To: <38554@nixpkgs.nixlore.dev>
References: <38554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38554#issuecomment-379480087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38554&attempt_id=25c63932-bf5b-4dec-9c09-6d91dbf1ee54)

Attempted: insomnia

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x52qaj81hs0q30360p9cr4zp0wq1cjcp-insomnia-5.15.0
shrinking /nix/store/x52qaj81hs0q30360p9cr4zp0wq1cjcp-insomnia-5.15.0/share/insomnia/insomnia
shrinking /nix/store/x52qaj81hs0q30360p9cr4zp0wq1cjcp-insomnia-5.15.0/lib/libffmpeg.so
shrinking /nix/store/x52qaj81hs0q30360p9cr4zp0wq1cjcp-insomnia-5.15.0/lib/libnode.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x52qaj81hs0q30360p9cr4zp0wq1cjcp-insomnia-5.15.0/lib  /nix/store/x52qaj81hs0q30360p9cr4zp0wq1cjcp-insomnia-5.15.0/bin
patching script interpreter paths in /nix/store/x52qaj81hs0q30360p9cr4zp0wq1cjcp-insomnia-5.15.0
checking for references to /tmp/nix-build-insomnia-5.15.0.drv-0 in /nix/store/x52qaj81hs0q30360p9cr4zp0wq1cjcp-insomnia-5.15.0...
/nix/store/x52qaj81hs0q30360p9cr4zp0wq1cjcp-insomnia-5.15.0
```
