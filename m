From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entr: 4.0 -> 4.1
Date: Tue, 19 Jun 2018 19:14:23 +0000
Message-ID: <42260.c398512905@nixpkgs.nixlore.dev>
In-Reply-To: <42260@nixpkgs.nixlore.dev>
References: <42260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42260#issuecomment-398512905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42260&attempt_id=dc1a15f3-bd68-4509-9953-70bc09eccfae)

Attempted: entr

Partial log (click to expand)
```
install -m 644 entr.1 /nix/store/kmhfbqdvd2wqrix2px5vrqvnsgfi38is-entr-4.1/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kmhfbqdvd2wqrix2px5vrqvnsgfi38is-entr-4.1
shrinking /nix/store/kmhfbqdvd2wqrix2px5vrqvnsgfi38is-entr-4.1/bin/entr
gzipping man pages under /nix/store/kmhfbqdvd2wqrix2px5vrqvnsgfi38is-entr-4.1/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kmhfbqdvd2wqrix2px5vrqvnsgfi38is-entr-4.1/bin
patching script interpreter paths in /nix/store/kmhfbqdvd2wqrix2px5vrqvnsgfi38is-entr-4.1
checking for references to /build in /nix/store/kmhfbqdvd2wqrix2px5vrqvnsgfi38is-entr-4.1...
/nix/store/kmhfbqdvd2wqrix2px5vrqvnsgfi38is-entr-4.1
```
