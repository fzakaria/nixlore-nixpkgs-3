From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.33 -> 5.34
Date: Wed, 01 Aug 2018 07:33:27 +0000
Message-ID: <44295.c409479139@nixpkgs.nixlore.dev>
In-Reply-To: <44295@nixpkgs.nixlore.dev>
References: <44295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44295#issuecomment-409479139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44295&attempt_id=bd567c9e-caea-451e-afc2-95d0e358fe18)

Attempted: file

Partial log (click to expand)
```
make[1]: Leaving directory '/build/file-5.34'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fjm8b0s76s86j9p7dgwia0lr15564ack-file-5.34
shrinking /nix/store/fjm8b0s76s86j9p7dgwia0lr15564ack-file-5.34/lib/libmagic.so.1.0.0
shrinking /nix/store/fjm8b0s76s86j9p7dgwia0lr15564ack-file-5.34/bin/file
gzipping man pages under /nix/store/fjm8b0s76s86j9p7dgwia0lr15564ack-file-5.34/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fjm8b0s76s86j9p7dgwia0lr15564ack-file-5.34/lib  /nix/store/fjm8b0s76s86j9p7dgwia0lr15564ack-file-5.34/bin
patching script interpreter paths in /nix/store/fjm8b0s76s86j9p7dgwia0lr15564ack-file-5.34
checking for references to /build in /nix/store/fjm8b0s76s86j9p7dgwia0lr15564ack-file-5.34...
```
