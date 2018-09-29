From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine: 3.0.2 -> 3.0.3, 3.17 -> 3.18
Date: Sat, 29 Sep 2018 06:04:40 +0000
Message-ID: <46738.c425619179@nixpkgs.nixlore.dev>
In-Reply-To: <46738@nixpkgs.nixlore.dev>
References: <46738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46738#issuecomment-425619179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46738&attempt_id=4d749258-393f-48f6-bd86-17a48c687fdb)

Attempted: wine, winetricks

Partial log (click to expand)
```
install -d /nix/store/whlfp0n94j9gpi7c1iacnmbr0xwz8m6r-winetricks-20180815/share/bash-completion/completions
install -m 644 src/winetricks.bash-completion /nix/store/whlfp0n94j9gpi7c1iacnmbr0xwz8m6r-winetricks-20180815/share/bash-completion/completions/winetricks
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/whlfp0n94j9gpi7c1iacnmbr0xwz8m6r-winetricks-20180815
gzipping man pages under /nix/store/whlfp0n94j9gpi7c1iacnmbr0xwz8m6r-winetricks-20180815/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/whlfp0n94j9gpi7c1iacnmbr0xwz8m6r-winetricks-20180815/bin
patching script interpreter paths in /nix/store/whlfp0n94j9gpi7c1iacnmbr0xwz8m6r-winetricks-20180815
/nix/store/whlfp0n94j9gpi7c1iacnmbr0xwz8m6r-winetricks-20180815/bin/winetricks: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/whlfp0n94j9gpi7c1iacnmbr0xwz8m6r-winetricks-20180815...
```
