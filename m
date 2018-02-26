From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: 1.20.2 -> 1.22
Date: Mon, 26 Feb 2018 09:37:31 +0000
Message-ID: <35640.c368442205@nixpkgs.nixlore.dev>
In-Reply-To: <35640@nixpkgs.nixlore.dev>
References: <35640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35640#issuecomment-368442205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35640&attempt_id=fa79420e-204c-42e7-a78e-2184db573ee7)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6w63mywdbpisnbl2is6iqawciya85kv7-fakeroot-1.22
shrinking /nix/store/6w63mywdbpisnbl2is6iqawciya85kv7-fakeroot-1.22/bin/faked
shrinking /nix/store/6w63mywdbpisnbl2is6iqawciya85kv7-fakeroot-1.22/lib/libfakeroot-0.so
gzipping man pages under /nix/store/6w63mywdbpisnbl2is6iqawciya85kv7-fakeroot-1.22/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6w63mywdbpisnbl2is6iqawciya85kv7-fakeroot-1.22/lib  /nix/store/6w63mywdbpisnbl2is6iqawciya85kv7-fakeroot-1.22/bin 
patching script interpreter paths in /nix/store/6w63mywdbpisnbl2is6iqawciya85kv7-fakeroot-1.22
checking for references to /tmp/nix-build-fakeroot-1.22.drv-0 in /nix/store/6w63mywdbpisnbl2is6iqawciya85kv7-fakeroot-1.22...
/nix/store/6w63mywdbpisnbl2is6iqawciya85kv7-fakeroot-1.22
```
