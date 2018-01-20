From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geis: fix python programs
Date: Sat, 20 Jan 2018 15:52:24 +0000
Message-ID: <34036.r90306980@nixpkgs.nixlore.dev>
In-Reply-To: <34036@nixpkgs.nixlore.dev>
References: <34036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34036#pullrequestreview-90306980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
shrinking /nix/store/4vq8bbgkpgzcsdww4344sr2fslpzz2sp-geis-2.2.17/lib/python3.6/site-packages/_geis_bindings.so
shrinking /nix/store/4vq8bbgkpgzcsdww4344sr2fslpzz2sp-geis-2.2.17/lib/libgeis.so.1.3.0
gzipping man pages under /nix/store/4vq8bbgkpgzcsdww4344sr2fslpzz2sp-geis-2.2.17/share/man/
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4vq8bbgkpgzcsdww4344sr2fslpzz2sp-geis-2.2.17/lib  /nix/store/4vq8bbgkpgzcsdww4344sr2fslpzz2sp-geis-2.2.17/bin
patching script interpreter paths in /nix/store/4vq8bbgkpgzcsdww4344sr2fslpzz2sp-geis-2.2.17
/nix/store/4vq8bbgkpgzcsdww4344sr2fslpzz2sp-geis-2.2.17/bin/.pygeis-wrapped: interpreter directive changed from "/usr/bin/python3" to "/nix/store/mn2c28fa7mp8ck3p74n80nls6g2w7flw-python3-3.6.4/bin/python3"
/nix/store/4vq8bbgkpgzcsdww4344sr2fslpzz2sp-geis-2.2.17/bin/.geisview-wrapped: interpreter directive changed from "/usr/bin/python3" to "/nix/store/mn2c28fa7mp8ck3p74n80nls6g2w7flw-python3-3.6.4/bin/python3"
checking for references to /build in /nix/store/4vq8bbgkpgzcsdww4344sr2fslpzz2sp-geis-2.2.17...
/nix/store/4vq8bbgkpgzcsdww4344sr2fslpzz2sp-geis-2.2.17
```
