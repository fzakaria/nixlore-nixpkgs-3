From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcmidi: 2018.06.13 -> 2018.06.23
Date: Thu, 28 Jun 2018 07:08:57 +0000
Message-ID: <42714.c400934866@nixpkgs.nixlore.dev>
In-Reply-To: <42714@nixpkgs.nixlore.dev>
References: <42714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42714#issuecomment-400934866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42714&attempt_id=63d00a9f-fef2-4127-a350-d3bc89246655)

Attempted: abcmidi

Partial log (click to expand)
```
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c  -m 644 VERSION /nix/store/r9x9zaqjy6d1vh1df8x4pq2d55wms83r-abcMIDI-2018.06.23/share/doc/abcmidi
# install manpages
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c  -d /nix/store/r9x9zaqjy6d1vh1df8x4pq2d55wms83r-abcMIDI-2018.06.23/share/man/man1
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c  -m 644 doc/*.1 /nix/store/r9x9zaqjy6d1vh1df8x4pq2d55wms83r-abcMIDI-2018.06.23/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/r9x9zaqjy6d1vh1df8x4pq2d55wms83r-abcMIDI-2018.06.23/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r9x9zaqjy6d1vh1df8x4pq2d55wms83r-abcMIDI-2018.06.23/bin
patching script interpreter paths in /nix/store/r9x9zaqjy6d1vh1df8x4pq2d55wms83r-abcMIDI-2018.06.23
/nix/store/r9x9zaqjy6d1vh1df8x4pq2d55wms83r-abcMIDI-2018.06.23
```
