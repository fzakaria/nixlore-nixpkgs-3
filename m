From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] gnupg: 2.2.6 -> 2.2.8
Date: Sun, 10 Jun 2018 21:35:31 +0000
Message-ID: <41809.c396083830@nixpkgs.nixlore.dev>
In-Reply-To: <41809@nixpkgs.nixlore.dev>
References: <41809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41809#issuecomment-396083830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41809&attempt_id=d8f65cec-efd1-4b4b-a042-f7400bb5ee32)

Attempted: gnupg

Partial log (click to expand)
```
shrinking /nix/store/4crix4fi2rwblglixr6j42kmiy8phf3z-gnupg-2.2.8/bin/gpgsm
gzipping man pages under /nix/store/4crix4fi2rwblglixr6j42kmiy8phf3z-gnupg-2.2.8/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4crix4fi2rwblglixr6j42kmiy8phf3z-gnupg-2.2.8/lib  /nix/store/4crix4fi2rwblglixr6j42kmiy8phf3z-gnupg-2.2.8/libexec  /nix/store/4crix4fi2rwblglixr6j42kmiy8phf3z-gnupg-2.2.8/bin  /nix/store/4crix4fi2rwblglixr6j42kmiy8phf3z-gnupg-2.2.8/sbin
patching script interpreter paths in /nix/store/4crix4fi2rwblglixr6j42kmiy8phf3z-gnupg-2.2.8
/nix/store/4crix4fi2rwblglixr6j42kmiy8phf3z-gnupg-2.2.8/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/4crix4fi2rwblglixr6j42kmiy8phf3z-gnupg-2.2.8/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/4crix4fi2rwblglixr6j42kmiy8phf3z-gnupg-2.2.8...
moving /nix/store/4crix4fi2rwblglixr6j42kmiy8phf3z-gnupg-2.2.8/sbin/* to /nix/store/4crix4fi2rwblglixr6j42kmiy8phf3z-gnupg-2.2.8/bin
/nix/store/4crix4fi2rwblglixr6j42kmiy8phf3z-gnupg-2.2.8
```
