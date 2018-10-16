From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.56 -> 0.1.58
Date: Tue, 16 Oct 2018 12:15:41 +0000
Message-ID: <48558.c430214327@nixpkgs.nixlore.dev>
In-Reply-To: <48558@nixpkgs.nixlore.dev>
References: <48558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48558#issuecomment-430214327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48558&attempt_id=bc5369d1-f055-4ab7-a65e-87038b4862d3)

Attempted: babl

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/9qpi27nfcv411fs5nhvzhpz5irpx3j5b-coreutils-8.30/bin/mkdir -p '/nix/store/7m6m3lgahpzvzqi9lip6mr8rcamxmbfd-babl-0.1.58/lib/pkgconfig'
 /nix/store/9qpi27nfcv411fs5nhvzhpz5irpx3j5b-coreutils-8.30/bin/install -c -m 644 babl.pc '/nix/store/7m6m3lgahpzvzqi9lip6mr8rcamxmbfd-babl-0.1.58/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-babl-0.1.58.drv-0/babl-0.1.58'
make[1]: Leaving directory '/private/tmp/nix-build-babl-0.1.58.drv-0/babl-0.1.58'
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7m6m3lgahpzvzqi9lip6mr8rcamxmbfd-babl-0.1.58/lib
patching script interpreter paths in /nix/store/7m6m3lgahpzvzqi9lip6mr8rcamxmbfd-babl-0.1.58
/nix/store/7m6m3lgahpzvzqi9lip6mr8rcamxmbfd-babl-0.1.58
```
