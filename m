From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: 6.14.2 -> 6.14.3, 8.11.2 -> 8.11.3, 9.11.1 -> 9.11.2
Date: Mon, 18 Jun 2018 09:15:52 +0000
Message-ID: <42089.c397992188@nixpkgs.nixlore.dev>
In-Reply-To: <42089@nixpkgs.nixlore.dev>
References: <42089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42089#issuecomment-397992188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42089&attempt_id=c17e5a43-1275-4104-bac2-66a9e8808084)

Attempted: nodejs-6_x, nodejs-8_x, nodejs-9_x

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nyrqa9ax03fs09maz8kmi1ff5a314snq-nodejs-9.11.2
shrinking /nix/store/nyrqa9ax03fs09maz8kmi1ff5a314snq-nodejs-9.11.2/bin/node
gzipping man pages under /nix/store/nyrqa9ax03fs09maz8kmi1ff5a314snq-nodejs-9.11.2/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nyrqa9ax03fs09maz8kmi1ff5a314snq-nodejs-9.11.2/lib  /nix/store/nyrqa9ax03fs09maz8kmi1ff5a314snq-nodejs-9.11.2/bin
patching script interpreter paths in /nix/store/nyrqa9ax03fs09maz8kmi1ff5a314snq-nodejs-9.11.2
checking for references to /build in /nix/store/nyrqa9ax03fs09maz8kmi1ff5a314snq-nodejs-9.11.2...
/nix/store/jdyjmn24mn2zz5mlq0a1d9fb1hpjardd-nodejs-6.14.3
/nix/store/2s3a1cg5jdkjzbz963pp060ajpkzfsnb-nodejs-8.11.3
/nix/store/nyrqa9ax03fs09maz8kmi1ff5a314snq-nodejs-9.11.2
```
