From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcmidi: 2018.03.08 -> 2018.03.21
Date: Sat, 31 Mar 2018 22:57:59 +0000
Message-ID: <38264.c377729329@nixpkgs.nixlore.dev>
In-Reply-To: <38264@nixpkgs.nixlore.dev>
References: <38264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38264#issuecomment-377729329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38264&attempt_id=6d48b7d6-d97e-4b37-8214-26ab0aba3ae3)

Attempted: abcmidi

Partial log (click to expand)
```
/nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c  -m 644 VERSION /nix/store/vymvk6fvqlj1wxmh2hbppiydx639amn4-abcMIDI-2018.03.21/share/doc/abcmidi
# install manpages
/nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c  -d /nix/store/vymvk6fvqlj1wxmh2hbppiydx639amn4-abcMIDI-2018.03.21/share/man/man1
/nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c  -m 644 doc/*.1 /nix/store/vymvk6fvqlj1wxmh2hbppiydx639amn4-abcMIDI-2018.03.21/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/vymvk6fvqlj1wxmh2hbppiydx639amn4-abcMIDI-2018.03.21/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vymvk6fvqlj1wxmh2hbppiydx639amn4-abcMIDI-2018.03.21/bin
patching script interpreter paths in /nix/store/vymvk6fvqlj1wxmh2hbppiydx639amn4-abcMIDI-2018.03.21
/nix/store/vymvk6fvqlj1wxmh2hbppiydx639amn4-abcMIDI-2018.03.21
```
