From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.4.8 -> 3.4.9
Date: Tue, 27 Feb 2018 06:04:37 +0000
Message-ID: <35803.c368757921@nixpkgs.nixlore.dev>
In-Reply-To: <35803@nixpkgs.nixlore.dev>
References: <35803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35803#issuecomment-368757921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35803&attempt_id=d3ee2810-8be1-4222-a61b-a747dd6e18d7)

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libsass-3.4.9.drv-0/libsass-3.4.9'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libsass-3.4.9.drv-0/libsass-3.4.9'
make[1]: Leaving directory '/private/tmp/nix-build-libsass-3.4.9.drv-0/libsass-3.4.9'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/adv5qxisi0lzc6r1mqaw6kj4f0nkrzi0-libsass-3.4.9/lib
patching script interpreter paths in /nix/store/adv5qxisi0lzc6r1mqaw6kj4f0nkrzi0-libsass-3.4.9
/nix/store/adv5qxisi0lzc6r1mqaw6kj4f0nkrzi0-libsass-3.4.9
```
