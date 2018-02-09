From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhash: 1.3.3 -> 2018-02-05
Date: Fri, 09 Feb 2018 16:58:44 +0000
Message-ID: <34627.c364492793@nixpkgs.nixlore.dev>
In-Reply-To: <34627@nixpkgs.nixlore.dev>
References: <34627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34627#issuecomment-364492793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34627&attempt_id=143ad212-dfbf-4e9d-a445-4a88182fdd32)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/afz17cd2mzvvhw6czwqbdy3l01vrh2a2-rhash-2018-02-05
shrinking /nix/store/afz17cd2mzvvhw6czwqbdy3l01vrh2a2-rhash-2018-02-05/bin/rhash
shrinking /nix/store/afz17cd2mzvvhw6czwqbdy3l01vrh2a2-rhash-2018-02-05/lib/librhash.so.0
gzipping man pages under /nix/store/afz17cd2mzvvhw6czwqbdy3l01vrh2a2-rhash-2018-02-05/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/afz17cd2mzvvhw6czwqbdy3l01vrh2a2-rhash-2018-02-05/lib  /nix/store/afz17cd2mzvvhw6czwqbdy3l01vrh2a2-rhash-2018-02-05/bin 
patching script interpreter paths in /nix/store/afz17cd2mzvvhw6czwqbdy3l01vrh2a2-rhash-2018-02-05
checking for references to /tmp/nix-build-rhash-2018-02-05.drv-0 in /nix/store/afz17cd2mzvvhw6czwqbdy3l01vrh2a2-rhash-2018-02-05...
/nix/store/afz17cd2mzvvhw6czwqbdy3l01vrh2a2-rhash-2018-02-05
```
