From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockfileProgs: 0.1.17 -> 0.1.18
Date: Fri, 07 Sep 2018 00:49:35 +0000
Message-ID: <46248.c419285899@nixpkgs.nixlore.dev>
In-Reply-To: <46248@nixpkgs.nixlore.dev>
References: <46248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46248#issuecomment-419285899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46248&attempt_id=b8811698-24e7-4ce1-beae-0f2f899bf8f8)

Attempted: lockfileProgs

Partial log (click to expand)
```
           ln -sf lockfile-progs.1 mail-unlock.1 && \
           ln -sf lockfile-progs.1 mail-touchlock.1)
installing
post-installation fixup
moving /nix/store/w142m5r5lc2lz06w5yqfk16fxllq7pwy-lockfile-progs-0.1.18/man to /nix/store/w142m5r5lc2lz06w5yqfk16fxllq7pwy-lockfile-progs-0.1.18/share/man
gzipping man pages under /nix/store/w142m5r5lc2lz06w5yqfk16fxllq7pwy-lockfile-progs-0.1.18/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w142m5r5lc2lz06w5yqfk16fxllq7pwy-lockfile-progs-0.1.18/bin
patching script interpreter paths in /nix/store/w142m5r5lc2lz06w5yqfk16fxllq7pwy-lockfile-progs-0.1.18
/nix/store/w142m5r5lc2lz06w5yqfk16fxllq7pwy-lockfile-progs-0.1.18
```
