From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.25 -> 1.8.25p1 (bugfix for systems w/o ppoll)
Date: Sat, 15 Sep 2018 05:08:25 +0000
Message-ID: <46682.c421531665@nixpkgs.nixlore.dev>
In-Reply-To: <46682@nixpkgs.nixlore.dev>
References: <46682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46682#issuecomment-421531665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46682&attempt_id=e4e5cda7-9300-4686-93f3-e0d3804e8355)

Attempted: sudo

Partial log (click to expand)
```
shrinking /nix/store/0ffykrzff0s2zkhgzp2qbkdibvspcnqr-sudo-1.8.25p1/bin/sudoreplay
shrinking /nix/store/0ffykrzff0s2zkhgzp2qbkdibvspcnqr-sudo-1.8.25p1/bin/sudo
shrinking /nix/store/0ffykrzff0s2zkhgzp2qbkdibvspcnqr-sudo-1.8.25p1/bin/cvtsudoers
gzipping man pages under /nix/store/0ffykrzff0s2zkhgzp2qbkdibvspcnqr-sudo-1.8.25p1/share/man/
strip is /nix/store/2wds0imn9hw7bmana0m1ffb9zm8kcgvd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ffykrzff0s2zkhgzp2qbkdibvspcnqr-sudo-1.8.25p1/libexec  /nix/store/0ffykrzff0s2zkhgzp2qbkdibvspcnqr-sudo-1.8.25p1/bin  /nix/store/0ffykrzff0s2zkhgzp2qbkdibvspcnqr-sudo-1.8.25p1/sbin
patching script interpreter paths in /nix/store/0ffykrzff0s2zkhgzp2qbkdibvspcnqr-sudo-1.8.25p1
checking for references to /build in /nix/store/0ffykrzff0s2zkhgzp2qbkdibvspcnqr-sudo-1.8.25p1...
moving /nix/store/0ffykrzff0s2zkhgzp2qbkdibvspcnqr-sudo-1.8.25p1/sbin/* to /nix/store/0ffykrzff0s2zkhgzp2qbkdibvspcnqr-sudo-1.8.25p1/bin
/nix/store/0ffykrzff0s2zkhgzp2qbkdibvspcnqr-sudo-1.8.25p1
```
