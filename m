From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcmidi: 2018.04.24 -> 2018.05.02
Date: Mon, 07 May 2018 14:27:36 +0000
Message-ID: <40122.c387082330@nixpkgs.nixlore.dev>
In-Reply-To: <40122@nixpkgs.nixlore.dev>
References: <40122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40122#issuecomment-387082330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40122&attempt_id=66ba5c31-fba1-48d7-b801-9da90070401f)

Attempted: abcmidi

Partial log (click to expand)
```
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c  -m 644 VERSION /nix/store/csnyhjpkal566s3b5d0kfl77b24czz31-abcMIDI-2018.05.02/share/doc/abcmidi
# install manpages
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c  -d /nix/store/csnyhjpkal566s3b5d0kfl77b24czz31-abcMIDI-2018.05.02/share/man/man1
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c  -m 644 doc/*.1 /nix/store/csnyhjpkal566s3b5d0kfl77b24czz31-abcMIDI-2018.05.02/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/csnyhjpkal566s3b5d0kfl77b24czz31-abcMIDI-2018.05.02/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/csnyhjpkal566s3b5d0kfl77b24czz31-abcMIDI-2018.05.02/bin
patching script interpreter paths in /nix/store/csnyhjpkal566s3b5d0kfl77b24czz31-abcMIDI-2018.05.02
/nix/store/csnyhjpkal566s3b5d0kfl77b24czz31-abcMIDI-2018.05.02
```
