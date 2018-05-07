From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.9 -> 0.18.10
Date: Mon, 07 May 2018 09:41:54 +0000
Message-ID: <40094.c387014028@nixpkgs.nixlore.dev>
In-Reply-To: <40094@nixpkgs.nixlore.dev>
References: <40094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40094#issuecomment-387014028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40094&attempt_id=1e2ec7fe-f994-49b0-be4a-b09b2dc57a5a)

Attempted: libraw

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/i8q3ihv4png254h41vd9vahx2xg3v3dj-libraw-0.18.10-dev
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i8q3ihv4png254h41vd9vahx2xg3v3dj-libraw-0.18.10-dev/lib
patching script interpreter paths in /nix/store/i8q3ihv4png254h41vd9vahx2xg3v3dj-libraw-0.18.10-dev
checking for references to /build in /nix/store/i8q3ihv4png254h41vd9vahx2xg3v3dj-libraw-0.18.10-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/hach2d246k3894kvix2kq6907mwijj7r-libraw-0.18.10-doc
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hach2d246k3894kvix2kq6907mwijj7r-libraw-0.18.10-doc
checking for references to /build in /nix/store/hach2d246k3894kvix2kq6907mwijj7r-libraw-0.18.10-doc...
/nix/store/imacfs7yzygncrpqj8rad5l2573j8j5a-libraw-0.18.10
```
