From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: 20180830 -> 20181031
Date: Thu, 01 Nov 2018 16:44:38 +0000
Message-ID: <49601.c435104469@nixpkgs.nixlore.dev>
In-Reply-To: <49601@nixpkgs.nixlore.dev>
References: <49601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49601#issuecomment-435104469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49601&attempt_id=f8e49fa5-cee2-42d6-bda0-fa771a3c9270)

Attempted: gn

Partial log (click to expand)
```
install: creating directory '/nix/store/qq39r7z9ic1bfmvj92p32hlrp51gvy5q-gn-20181031/bin'
'out/gn' -> '/nix/store/qq39r7z9ic1bfmvj92p32hlrp51gvy5q-gn-20181031/bin/gn'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qq39r7z9ic1bfmvj92p32hlrp51gvy5q-gn-20181031
shrinking /nix/store/qq39r7z9ic1bfmvj92p32hlrp51gvy5q-gn-20181031/bin/gn
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qq39r7z9ic1bfmvj92p32hlrp51gvy5q-gn-20181031/bin
patching script interpreter paths in /nix/store/qq39r7z9ic1bfmvj92p32hlrp51gvy5q-gn-20181031
checking for references to /build in /nix/store/qq39r7z9ic1bfmvj92p32hlrp51gvy5q-gn-20181031...
/nix/store/qq39r7z9ic1bfmvj92p32hlrp51gvy5q-gn-20181031
```
