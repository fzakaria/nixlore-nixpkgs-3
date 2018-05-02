From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 5.16.0 -> 5.16.1
Date: Wed, 02 May 2018 22:21:22 +0000
Message-ID: <39890.c386139584@nixpkgs.nixlore.dev>
In-Reply-To: <39890@nixpkgs.nixlore.dev>
References: <39890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39890#issuecomment-386139584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39890&attempt_id=2b5ecbcc-8bae-4e25-8405-8796be60542c)

Attempted: insomnia

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ipbmvgywl4835c6ryl95nigfz2cvmkd7-insomnia-5.16.1
shrinking /nix/store/ipbmvgywl4835c6ryl95nigfz2cvmkd7-insomnia-5.16.1/share/insomnia/insomnia
shrinking /nix/store/ipbmvgywl4835c6ryl95nigfz2cvmkd7-insomnia-5.16.1/lib/libnode.so
shrinking /nix/store/ipbmvgywl4835c6ryl95nigfz2cvmkd7-insomnia-5.16.1/lib/libffmpeg.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ipbmvgywl4835c6ryl95nigfz2cvmkd7-insomnia-5.16.1/lib  /nix/store/ipbmvgywl4835c6ryl95nigfz2cvmkd7-insomnia-5.16.1/bin
patching script interpreter paths in /nix/store/ipbmvgywl4835c6ryl95nigfz2cvmkd7-insomnia-5.16.1
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/ipbmvgywl4835c6ryl95nigfz2cvmkd7-insomnia-5.16.1...
/nix/store/ipbmvgywl4835c6ryl95nigfz2cvmkd7-insomnia-5.16.1
```
