From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 808 -> 807
Date: Wed, 03 Oct 2018 18:30:26 +0000
Message-ID: <47778.c426746630@nixpkgs.nixlore.dev>
In-Reply-To: <47778@nixpkgs.nixlore.dev>
References: <47778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47778#issuecomment-426746630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47778&attempt_id=a9bda3d2-aff1-4354-a6a7-3222f5785af0)

Attempted: j

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6jjhjg7z65dp92rrpi7sq8qi6qvkrvb3-j-807
shrinking /nix/store/6jjhjg7z65dp92rrpi7sq8qi6qvkrvb3-j-807/bin/jconsole
shrinking /nix/store/6jjhjg7z65dp92rrpi7sq8qi6qvkrvb3-j-807/bin/libj.so
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6jjhjg7z65dp92rrpi7sq8qi6qvkrvb3-j-807/bin
patching script interpreter paths in /nix/store/6jjhjg7z65dp92rrpi7sq8qi6qvkrvb3-j-807
checking for references to /build in /nix/store/6jjhjg7z65dp92rrpi7sq8qi6qvkrvb3-j-807...
/nix/store/6jjhjg7z65dp92rrpi7sq8qi6qvkrvb3-j-807
```
