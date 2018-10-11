From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `nload` output corrupting a few seconds after starting
Date: Thu, 11 Oct 2018 12:32:42 +0000
Message-ID: <48017.c428937520@nixpkgs.nixlore.dev>
In-Reply-To: <48017@nixpkgs.nixlore.dev>
References: <48017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48017#issuecomment-428937520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48017&attempt_id=af43000d-ba6f-41e3-b1cf-61006c8cd6d4)

Attempted: nload

Partial log (click to expand)
```
make[1]: Leaving directory '/build/nload-0.7.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wj98jglp5z4pdjh6dzhfscl80i7ify8d-nload-0.7.4
shrinking /nix/store/wj98jglp5z4pdjh6dzhfscl80i7ify8d-nload-0.7.4/bin/nload
gzipping man pages under /nix/store/wj98jglp5z4pdjh6dzhfscl80i7ify8d-nload-0.7.4/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wj98jglp5z4pdjh6dzhfscl80i7ify8d-nload-0.7.4/bin
patching script interpreter paths in /nix/store/wj98jglp5z4pdjh6dzhfscl80i7ify8d-nload-0.7.4
checking for references to /build in /nix/store/wj98jglp5z4pdjh6dzhfscl80i7ify8d-nload-0.7.4...
/nix/store/wj98jglp5z4pdjh6dzhfscl80i7ify8d-nload-0.7.4
```
