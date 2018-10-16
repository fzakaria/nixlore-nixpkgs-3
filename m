From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] radare2: 2.9.0 -> 3.0.0, fix to use deps we provide
Date: Tue, 16 Oct 2018 18:14:01 +0000
Message-ID: <48581.c430341634@nixpkgs.nixlore.dev>
In-Reply-To: <48581@nixpkgs.nixlore.dev>
References: <48581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48581#issuecomment-430341634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48581&attempt_id=fa931822-e938-49fa-beb2-bfa8712d8109)

Attempted: r2-for-cutter, radare2

Partial log (click to expand)
```
shrinking /nix/store/lykcpvxrgpladb3d7z8ci2f8502cq5px-radare2-2018-08-14/lib/libr_hash.so.2.9.0-git
shrinking /nix/store/lykcpvxrgpladb3d7z8ci2f8502cq5px-radare2-2018-08-14/lib/libr_util.so.2.9.0-git
gzipping man pages under /nix/store/lykcpvxrgpladb3d7z8ci2f8502cq5px-radare2-2018-08-14/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lykcpvxrgpladb3d7z8ci2f8502cq5px-radare2-2018-08-14/lib  /nix/store/lykcpvxrgpladb3d7z8ci2f8502cq5px-radare2-2018-08-14/bin
patching script interpreter paths in /nix/store/lykcpvxrgpladb3d7z8ci2f8502cq5px-radare2-2018-08-14
/nix/store/lykcpvxrgpladb3d7z8ci2f8502cq5px-radare2-2018-08-14/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lykcpvxrgpladb3d7z8ci2f8502cq5px-radare2-2018-08-14...
/nix/store/lykcpvxrgpladb3d7z8ci2f8502cq5px-radare2-2018-08-14
/nix/store/087bm04fps8avkh88vzp5chyxxqy32fb-radare2-3.0.0
```
