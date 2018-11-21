From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.174 -> 0.175
Date: Wed, 21 Nov 2018 23:42:54 +0000
Message-ID: <50797.c440851582@nixpkgs.nixlore.dev>
In-Reply-To: <50797@nixpkgs.nixlore.dev>
References: <50797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50797#issuecomment-440851582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50797&attempt_id=4b2cd581-f840-42ff-95ed-41b2f5a8d2e4)

Attempted: rpm

Partial log (click to expand)
```
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1f9af0w8cii17pi3mk2wlngkr6xl1352-rpm-4.14.2.1-dev/lib
patching script interpreter paths in /nix/store/1f9af0w8cii17pi3mk2wlngkr6xl1352-rpm-4.14.2.1-dev
checking for references to /build/ in /nix/store/1f9af0w8cii17pi3mk2wlngkr6xl1352-rpm-4.14.2.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/g6spqh1ywppk02mp0rsvfzjlwgnqwyri-rpm-4.14.2.1-man
gzipping man pages under /nix/store/g6spqh1ywppk02mp0rsvfzjlwgnqwyri-rpm-4.14.2.1-man/share/man/
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g6spqh1ywppk02mp0rsvfzjlwgnqwyri-rpm-4.14.2.1-man
checking for references to /build/ in /nix/store/g6spqh1ywppk02mp0rsvfzjlwgnqwyri-rpm-4.14.2.1-man...
/nix/store/p43xbbsppgp8yhsdz1asqqgqxnpdsx2p-rpm-4.14.2.1
```
