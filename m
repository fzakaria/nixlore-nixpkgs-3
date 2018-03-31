From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.1.0 -> 6.2.0
Date: Sat, 31 Mar 2018 03:32:21 +0000
Message-ID: <38164.c377662582@nixpkgs.nixlore.dev>
In-Reply-To: <38164@nixpkgs.nixlore.dev>
References: <38164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38164#issuecomment-377662582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38164&attempt_id=2ded9d28-e6b1-43b9-a54d-7f4c2ad87703)

Attempted: pmd

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/flm3k0shklh231zj06ksx2h0zvb1kvp5-pmd-6.2.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/flm3k0shklh231zj06ksx2h0zvb1kvp5-pmd-6.2.0/lib  /nix/store/flm3k0shklh231zj06ksx2h0zvb1kvp5-pmd-6.2.0/bin
patching script interpreter paths in /nix/store/flm3k0shklh231zj06ksx2h0zvb1kvp5-pmd-6.2.0
/nix/store/flm3k0shklh231zj06ksx2h0zvb1kvp5-pmd-6.2.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/flm3k0shklh231zj06ksx2h0zvb1kvp5-pmd-6.2.0...
/nix/store/flm3k0shklh231zj06ksx2h0zvb1kvp5-pmd-6.2.0
```
