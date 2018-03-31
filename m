From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.5.1 -> 3.5.2
Date: Sat, 31 Mar 2018 12:43:28 +0000
Message-ID: <38214.c377690516@nixpkgs.nixlore.dev>
In-Reply-To: <38214@nixpkgs.nixlore.dev>
References: <38214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38214#issuecomment-377690516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38214&attempt_id=f622fb52-ae28-4a24-af4a-b6e65746c164)

Attempted: libsass

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libsass-3.5.2.drv-0/libsass-3.5.2'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libsass-3.5.2.drv-0/libsass-3.5.2'
make[1]: Leaving directory '/private/tmp/nix-build-libsass-3.5.2.drv-0/libsass-3.5.2'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1dnmh6qyfgyxkqh1z35v148yzhv9gl4p-libsass-3.5.2/lib
patching script interpreter paths in /nix/store/1dnmh6qyfgyxkqh1z35v148yzhv9gl4p-libsass-3.5.2
/nix/store/1dnmh6qyfgyxkqh1z35v148yzhv9gl4p-libsass-3.5.2
```
