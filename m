From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marp: 0.0.13 -> 0.0.14
Date: Wed, 28 Nov 2018 20:01:56 +0000
Message-ID: <50757.c442585075@nixpkgs.nixlore.dev>
In-Reply-To: <50757@nixpkgs.nixlore.dev>
References: <50757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50757#issuecomment-442585075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50757&attempt_id=560e3519-6e4f-4769-bf40-a0463ba3a452)

Attempted: marp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bfmjpk5k4l1kka6dpqmg4m6iigscyisn-marp-0.0.14
shrinking /nix/store/bfmjpk5k4l1kka6dpqmg4m6iigscyisn-marp-0.0.14/lib/marp/Marp
shrinking /nix/store/bfmjpk5k4l1kka6dpqmg4m6iigscyisn-marp-0.0.14/lib/marp/libnode.so
shrinking /nix/store/bfmjpk5k4l1kka6dpqmg4m6iigscyisn-marp-0.0.14/lib/marp/libffmpeg.so
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bfmjpk5k4l1kka6dpqmg4m6iigscyisn-marp-0.0.14/lib  /nix/store/bfmjpk5k4l1kka6dpqmg4m6iigscyisn-marp-0.0.14/bin
patching script interpreter paths in /nix/store/bfmjpk5k4l1kka6dpqmg4m6iigscyisn-marp-0.0.14
checking for references to /build in /nix/store/bfmjpk5k4l1kka6dpqmg4m6iigscyisn-marp-0.0.14...
/nix/store/bfmjpk5k4l1kka6dpqmg4m6iigscyisn-marp-0.0.14
```
