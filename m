From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcmidi: 2018.04.18 -> 2018.04.24
Date: Tue, 01 May 2018 06:35:58 +0000
Message-ID: <39796.c385609707@nixpkgs.nixlore.dev>
In-Reply-To: <39796@nixpkgs.nixlore.dev>
References: <39796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39796#issuecomment-385609707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39796&attempt_id=ca53083b-48e9-4f83-8bae-a86dcc6fa574)

Attempted: abcmidi

Partial log (click to expand)
```
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c  -m 644 VERSION /nix/store/i2fy41v96s62vpl50sq9r5dd6dm3x8s3-abcMIDI-2018.04.24/share/doc/abcmidi
# install manpages
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c  -d /nix/store/i2fy41v96s62vpl50sq9r5dd6dm3x8s3-abcMIDI-2018.04.24/share/man/man1
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c  -m 644 doc/*.1 /nix/store/i2fy41v96s62vpl50sq9r5dd6dm3x8s3-abcMIDI-2018.04.24/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/i2fy41v96s62vpl50sq9r5dd6dm3x8s3-abcMIDI-2018.04.24/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i2fy41v96s62vpl50sq9r5dd6dm3x8s3-abcMIDI-2018.04.24/bin
patching script interpreter paths in /nix/store/i2fy41v96s62vpl50sq9r5dd6dm3x8s3-abcMIDI-2018.04.24
/nix/store/i2fy41v96s62vpl50sq9r5dd6dm3x8s3-abcMIDI-2018.04.24
```
