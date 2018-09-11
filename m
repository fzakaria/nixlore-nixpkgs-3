From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Tue, 11 Sep 2018 22:08:19 +0000
Message-ID: <46362.c420442618@nixpkgs.nixlore.dev>
In-Reply-To: <46362@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#issuecomment-420442618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46362&attempt_id=94eb011f-84ff-485c-aff8-69c1c39da94d)

Attempted: fd

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/f6k43h2zp448skjf1252hgndwhlsrz54-fd-7.1.0/man to /nix/store/f6k43h2zp448skjf1252hgndwhlsrz54-fd-7.1.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/f6k43h2zp448skjf1252hgndwhlsrz54-fd-7.1.0
shrinking /nix/store/f6k43h2zp448skjf1252hgndwhlsrz54-fd-7.1.0/bin/fd
gzipping man pages under /nix/store/f6k43h2zp448skjf1252hgndwhlsrz54-fd-7.1.0/share/man/
strip is /nix/store/rf59n87kcrrnrnw3l3s94q879m8vaspm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f6k43h2zp448skjf1252hgndwhlsrz54-fd-7.1.0/bin
patching script interpreter paths in /nix/store/f6k43h2zp448skjf1252hgndwhlsrz54-fd-7.1.0
checking for references to /build in /nix/store/f6k43h2zp448skjf1252hgndwhlsrz54-fd-7.1.0...
/nix/store/f6k43h2zp448skjf1252hgndwhlsrz54-fd-7.1.0
```
