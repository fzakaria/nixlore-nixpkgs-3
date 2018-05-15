From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gcc,gcc8: {revert gcc to gcc7, mark gcc8 as broken} on Darwin
Date: Tue, 15 May 2018 14:25:53 +0000
Message-ID: <40519.c389186382@nixpkgs.nixlore.dev>
In-Reply-To: <40519@nixpkgs.nixlore.dev>
References: <40519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40519#issuecomment-389186382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40519&attempt_id=8c51106d-a065-4bd1-aee7-e3d05fb8e86b)

Attempted: gcc, gcc8

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hpf6m0i97yarzzq8kysscjy65sb8dj1c-gcc-wrapper-8.1.0
strip is /nix/store/85wqgd5aj4g57g1fsrnmdbq4mf1kz957-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hpf6m0i97yarzzq8kysscjy65sb8dj1c-gcc-wrapper-8.1.0/bin
patching script interpreter paths in /nix/store/hpf6m0i97yarzzq8kysscjy65sb8dj1c-gcc-wrapper-8.1.0
checking for references to /build in /nix/store/hpf6m0i97yarzzq8kysscjy65sb8dj1c-gcc-wrapper-8.1.0...
strip is /nix/store/85wqgd5aj4g57g1fsrnmdbq4mf1kz957-binutils-2.30/bin/strip
strip is /nix/store/85wqgd5aj4g57g1fsrnmdbq4mf1kz957-binutils-2.30/bin/strip
/nix/store/kipwb9z13wdkkd7p8d69ni2pqs5c27f3-gcc-wrapper-8.1.0
/nix/store/hpf6m0i97yarzzq8kysscjy65sb8dj1c-gcc-wrapper-8.1.0
```
