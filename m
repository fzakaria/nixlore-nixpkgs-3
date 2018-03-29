From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] untex: 1.2 -> 1.3
Date: Thu, 29 Mar 2018 15:16:33 +0000
Message-ID: <38045.c377269328@nixpkgs.nixlore.dev>
In-Reply-To: <38045@nixpkgs.nixlore.dev>
References: <38045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38045#issuecomment-377269328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38045&attempt_id=5075562e-e18e-4312-a9cf-226453315786)

Attempted: untex

Partial log (click to expand)
```
chmod 644 /nix/store/hpfzwp3c9jgiv9rkb7sswqjq3a6qlk7q-untex-1.3/share/man/man1/untex.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hpfzwp3c9jgiv9rkb7sswqjq3a6qlk7q-untex-1.3
shrinking /nix/store/hpfzwp3c9jgiv9rkb7sswqjq3a6qlk7q-untex-1.3/bin/untex
gzipping man pages under /nix/store/hpfzwp3c9jgiv9rkb7sswqjq3a6qlk7q-untex-1.3/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hpfzwp3c9jgiv9rkb7sswqjq3a6qlk7q-untex-1.3/bin
patching script interpreter paths in /nix/store/hpfzwp3c9jgiv9rkb7sswqjq3a6qlk7q-untex-1.3
checking for references to /build in /nix/store/hpfzwp3c9jgiv9rkb7sswqjq3a6qlk7q-untex-1.3...
/nix/store/hpfzwp3c9jgiv9rkb7sswqjq3a6qlk7q-untex-1.3
```
