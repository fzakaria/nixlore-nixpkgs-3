From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] radare2: 2.9.0 -> 3.0.0, fix to use deps we provide
Date: Tue, 16 Oct 2018 18:01:37 +0000
Message-ID: <48581.c430337501@nixpkgs.nixlore.dev>
In-Reply-To: <48581@nixpkgs.nixlore.dev>
References: <48581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48581#issuecomment-430337501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48581&attempt_id=cf4d3ebf-4063-4746-bd15-959156f9337d)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/087bm04fps8avkh88vzp5chyxxqy32fb-radare2-3.0.0/lib/libr_socket.so.3.0.0
shrinking /nix/store/087bm04fps8avkh88vzp5chyxxqy32fb-radare2-3.0.0/lib/libr_crypto.so.3.0.0
shrinking /nix/store/087bm04fps8avkh88vzp5chyxxqy32fb-radare2-3.0.0/lib/libr_hash.so.3.0.0
shrinking /nix/store/087bm04fps8avkh88vzp5chyxxqy32fb-radare2-3.0.0/lib/libr_util.so.3.0.0
gzipping man pages under /nix/store/087bm04fps8avkh88vzp5chyxxqy32fb-radare2-3.0.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/087bm04fps8avkh88vzp5chyxxqy32fb-radare2-3.0.0/lib  /nix/store/087bm04fps8avkh88vzp5chyxxqy32fb-radare2-3.0.0/bin
patching script interpreter paths in /nix/store/087bm04fps8avkh88vzp5chyxxqy32fb-radare2-3.0.0
/nix/store/087bm04fps8avkh88vzp5chyxxqy32fb-radare2-3.0.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/087bm04fps8avkh88vzp5chyxxqy32fb-radare2-3.0.0...
```
