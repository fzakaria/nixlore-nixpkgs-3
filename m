From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balsa: 2.5.5 -> 2.5.6
Date: Fri, 15 Jun 2018 02:00:52 +0000
Message-ID: <42054.c397491283@nixpkgs.nixlore.dev>
In-Reply-To: <42054@nixpkgs.nixlore.dev>
References: <42054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42054#issuecomment-397491283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42054&attempt_id=df49b1dd-b606-4032-bbeb-1af9b6c3b43b)

Attempted: balsa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/wykjkb4727mn82ld6fahqzhda93p47kk-gpgme-1.11.1-dev/lib  /nix/store/wykjkb4727mn82ld6fahqzhda93p47kk-gpgme-1.11.1-dev/bin
patching script interpreter paths in /nix/store/wykjkb4727mn82ld6fahqzhda93p47kk-gpgme-1.11.1-dev
/nix/store/wykjkb4727mn82ld6fahqzhda93p47kk-gpgme-1.11.1-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/bkjfiwh7v0gbxfrynvm9xzj2h0xid604-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/wykjkb4727mn82ld6fahqzhda93p47kk-gpgme-1.11.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/zkqddqmxd3sbsqyazr363h2rpvf5g515-gpgme-1.11.1-info
strip is /nix/store/3c42aixy417vmgs0h5yl5806zx81qz8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zkqddqmxd3sbsqyazr363h2rpvf5g515-gpgme-1.11.1-info
checking for references to /build in /nix/store/zkqddqmxd3sbsqyazr363h2rpvf5g515-gpgme-1.11.1-info...
cannot build derivation '/nix/store/f8r5npmvxlhwskz9f2kvzbsm3ppj1yhw-balsa-2.5.6.drv': 2 dependencies couldn't be built
error: build of '/nix/store/f8r5npmvxlhwskz9f2kvzbsm3ppj1yhw-balsa-2.5.6.drv' failed
```
