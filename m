From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdparm: 9.55 -> 9.56
Date: Sat, 31 Mar 2018 15:13:20 +0000
Message-ID: <38232.c377699870@nixpkgs.nixlore.dev>
In-Reply-To: <38232@nixpkgs.nixlore.dev>
References: <38232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38232#issuecomment-377699870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38232&attempt_id=f8429131-2c67-4d3c-8afd-d35942dc6220)

Attempted: hdparm

Partial log (click to expand)
```
elif [ -d /nix/store/c646kg7w31rm3rz30n145jf77kjw2dmg-hdparm-9.56/man ]; then install -m 644 -D hdparm.8 /nix/store/c646kg7w31rm3rz30n145jf77kjw2dmg-hdparm-9.56/man/man8/hdparm.8 ; fi
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c646kg7w31rm3rz30n145jf77kjw2dmg-hdparm-9.56
shrinking /nix/store/c646kg7w31rm3rz30n145jf77kjw2dmg-hdparm-9.56/sbin/hdparm
gzipping man pages under /nix/store/c646kg7w31rm3rz30n145jf77kjw2dmg-hdparm-9.56/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c646kg7w31rm3rz30n145jf77kjw2dmg-hdparm-9.56/sbin
patching script interpreter paths in /nix/store/c646kg7w31rm3rz30n145jf77kjw2dmg-hdparm-9.56
checking for references to /tmp/nix-build-hdparm-9.56.drv-0 in /nix/store/c646kg7w31rm3rz30n145jf77kjw2dmg-hdparm-9.56...
moving /nix/store/c646kg7w31rm3rz30n145jf77kjw2dmg-hdparm-9.56/sbin/* to /nix/store/c646kg7w31rm3rz30n145jf77kjw2dmg-hdparm-9.56/bin
```
