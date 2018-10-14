From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: fix build w/musl by adding missing include
Date: Sun, 14 Oct 2018 01:13:20 +0000
Message-ID: <48355.c429588160@nixpkgs.nixlore.dev>
In-Reply-To: <48355@nixpkgs.nixlore.dev>
References: <48355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48355#issuecomment-429588160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48355&attempt_id=82648400-b049-447b-b4d8-48a12158fdff)

Attempted: libbsd

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libbsd-0.9.1.drv-0/libbsd-0.9.1'
make[1]: Leaving directory '/private/tmp/nix-build-libbsd-0.9.1.drv-0/libbsd-0.9.1'
post-installation fixup
gzipping man pages under /nix/store/lk178r7gj0y59x5i7lha74ia1inzida3-libbsd-0.9.1/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lk178r7gj0y59x5i7lha74ia1inzida3-libbsd-0.9.1/lib
patching script interpreter paths in /nix/store/lk178r7gj0y59x5i7lha74ia1inzida3-libbsd-0.9.1
/nix/store/lk178r7gj0y59x5i7lha74ia1inzida3-libbsd-0.9.1
```
