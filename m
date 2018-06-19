From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcmidi: 2018.05.02 -> 2018.06.13
Date: Tue, 19 Jun 2018 23:48:15 +0000
Message-ID: <42283.c398580273@nixpkgs.nixlore.dev>
In-Reply-To: <42283@nixpkgs.nixlore.dev>
References: <42283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42283#issuecomment-398580273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42283&attempt_id=b941ce8c-bf9d-46bb-ba60-7061bcf429e3)

Attempted: abcmidi

Partial log (click to expand)
```
/nix/store/phl4rr4zq1ydz4v3h4r1pkwnk81gq3ss-coreutils-8.29/bin/install -c  -m 644 VERSION /nix/store/wpgacj7kpn5x1sgcfddq265hi1qzpmiy-abcMIDI-2018.06.13/share/doc/abcmidi
# install manpages
/nix/store/phl4rr4zq1ydz4v3h4r1pkwnk81gq3ss-coreutils-8.29/bin/install -c  -d /nix/store/wpgacj7kpn5x1sgcfddq265hi1qzpmiy-abcMIDI-2018.06.13/share/man/man1
/nix/store/phl4rr4zq1ydz4v3h4r1pkwnk81gq3ss-coreutils-8.29/bin/install -c  -m 644 doc/*.1 /nix/store/wpgacj7kpn5x1sgcfddq265hi1qzpmiy-abcMIDI-2018.06.13/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/wpgacj7kpn5x1sgcfddq265hi1qzpmiy-abcMIDI-2018.06.13/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wpgacj7kpn5x1sgcfddq265hi1qzpmiy-abcMIDI-2018.06.13/bin
patching script interpreter paths in /nix/store/wpgacj7kpn5x1sgcfddq265hi1qzpmiy-abcMIDI-2018.06.13
/nix/store/wpgacj7kpn5x1sgcfddq265hi1qzpmiy-abcMIDI-2018.06.13
```
