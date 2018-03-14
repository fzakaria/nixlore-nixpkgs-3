From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: 0.5.1 -> 0.6.0
Date: Wed, 14 Mar 2018 08:53:51 +0000
Message-ID: <36804.c372947458@nixpkgs.nixlore.dev>
In-Reply-To: <36804@nixpkgs.nixlore.dev>
References: <36804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36804#issuecomment-372947458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36804&attempt_id=17bc1da7-d048-4f01-90e5-9e72fee6b5b8)

Attempted: notary

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fnvr5n55xfs1pkp36r61d74j25l6rw1i-notary-0.6.0-bin
shrinking /nix/store/fnvr5n55xfs1pkp36r61d74j25l6rw1i-notary-0.6.0-bin/bin/notary
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fnvr5n55xfs1pkp36r61d74j25l6rw1i-notary-0.6.0-bin/bin 
patching script interpreter paths in /nix/store/fnvr5n55xfs1pkp36r61d74j25l6rw1i-notary-0.6.0-bin
checking for references to /tmp/nix-build-notary-0.6.0.drv-0 in /nix/store/fnvr5n55xfs1pkp36r61d74j25l6rw1i-notary-0.6.0-bin...
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
/nix/store/fnvr5n55xfs1pkp36r61d74j25l6rw1i-notary-0.6.0-bin
```
