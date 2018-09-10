From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZHF 18.09: fix crypsetup build with python enabled.
Date: Mon, 10 Sep 2018 09:17:56 +0000
Message-ID: <46468.c419845576@nixpkgs.nixlore.dev>
In-Reply-To: <46468@nixpkgs.nixlore.dev>
References: <46468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46468#issuecomment-419845576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46468&attempt_id=1b1baef9-3527-4f3a-b1d0-e9b5f36c0c42)

Attempted: cryptsetup, pythonPackages.blivet

Partial log (click to expand)
```
Successfully installed blivet-0.67
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dqcliqfcfr5qrbjds1wy1wi9fg37i06k-python2.7-blivet-0.67
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dqcliqfcfr5qrbjds1wy1wi9fg37i06k-python2.7-blivet-0.67/lib
patching script interpreter paths in /nix/store/dqcliqfcfr5qrbjds1wy1wi9fg37i06k-python2.7-blivet-0.67
checking for references to /build in /nix/store/dqcliqfcfr5qrbjds1wy1wi9fg37i06k-python2.7-blivet-0.67...
/nix/store/5k51kz7kqbw5y2j890lk7ph9lkbnhxk9-cryptsetup-2.0.4
/nix/store/dqcliqfcfr5qrbjds1wy1wi9fg37i06k-python2.7-blivet-0.67
```
