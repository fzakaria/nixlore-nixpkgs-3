From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: remove build-time dependency on parallel (and perl)
Date: Tue, 20 Nov 2018 12:49:52 +0000
Message-ID: <50752.c440262031@nixpkgs.nixlore.dev>
In-Reply-To: <50752@nixpkgs.nixlore.dev>
References: <50752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50752#issuecomment-440262031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50752&attempt_id=b3ab36c3-fd50-40a6-bc66-fa6286a06677)

Attempted: direnv

Partial log (click to expand)
```
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/77kbz4ij3y1ybxvn2cjbsx9d7ifyh043-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/77kbz4ij3y1ybxvn2cjbsx9d7ifyh043-direnv-2.17.0-bin
checking for references to /build in /nix/store/77kbz4ij3y1ybxvn2cjbsx9d7ifyh043-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/vx7jgqvqjilawnpqaqvs2gg6zdq9fl21-direnv-2.17.0
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vx7jgqvqjilawnpqaqvs2gg6zdq9fl21-direnv-2.17.0
checking for references to /build in /nix/store/vx7jgqvqjilawnpqaqvs2gg6zdq9fl21-direnv-2.17.0...
/nix/store/77kbz4ij3y1ybxvn2cjbsx9d7ifyh043-direnv-2.17.0-bin
```
