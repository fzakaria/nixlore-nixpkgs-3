From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] di: 4.45 -> 4.46
Date: Tue, 01 May 2018 00:42:12 +0000
Message-ID: <39781.c385570491@nixpkgs.nixlore.dev>
In-Reply-To: <39781@nixpkgs.nixlore.dev>
References: <39781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39781#issuecomment-385570491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39781&attempt_id=e9731cf6-360e-4c40-a8b0-888d6f91ffbf)

Attempted: di

Partial log (click to expand)
```
test -d /nix/store/w2pw9a6bfqzxlpclmqg4myv1j3rhv2bk-di-4.46/share/man/man1 || mkdir -p /nix/store/w2pw9a6bfqzxlpclmqg4myv1j3rhv2bk-di-4.46/share/man/man1
cp -f di.1 /nix/store/w2pw9a6bfqzxlpclmqg4myv1j3rhv2bk-di-4.46/share/man/man1/di.1
chmod 644 /nix/store/w2pw9a6bfqzxlpclmqg4myv1j3rhv2bk-di-4.46/share/man/man1/di.1
make[1]: Leaving directory '/private/tmp/nix-build-di-4.46.drv-0/di-4.46'
post-installation fixup
gzipping man pages under /nix/store/w2pw9a6bfqzxlpclmqg4myv1j3rhv2bk-di-4.46/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w2pw9a6bfqzxlpclmqg4myv1j3rhv2bk-di-4.46/bin
patching script interpreter paths in /nix/store/w2pw9a6bfqzxlpclmqg4myv1j3rhv2bk-di-4.46
/nix/store/w2pw9a6bfqzxlpclmqg4myv1j3rhv2bk-di-4.46
```
