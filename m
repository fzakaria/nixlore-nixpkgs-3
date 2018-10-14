From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtoxcore: 0.2.3 -> 0.2.8
Date: Sun, 14 Oct 2018 00:29:07 +0000
Message-ID: <48350.c429586403@nixpkgs.nixlore.dev>
In-Reply-To: <48350@nixpkgs.nixlore.dev>
References: <48350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48350#issuecomment-429586403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48350&attempt_id=c050515c-8708-475a-b35f-f9da22b9787c)

Attempted: libtoxcore

Partial log (click to expand)
```
-- Installing: /nix/store/pj55zpwkrpzzrh2pr715d0x8zgqvl9ic-libtoxcore-0.2.8/include/tox/tox.h
-- Installing: /nix/store/pj55zpwkrpzzrh2pr715d0x8zgqvl9ic-libtoxcore-0.2.8/include/tox/toxav.h
-- Installing: /nix/store/pj55zpwkrpzzrh2pr715d0x8zgqvl9ic-libtoxcore-0.2.8/include/tox/toxencryptsave.h
-- Installing: /nix/store/pj55zpwkrpzzrh2pr715d0x8zgqvl9ic-libtoxcore-0.2.8/bin/DHT_bootstrap
-- Installing: /nix/store/pj55zpwkrpzzrh2pr715d0x8zgqvl9ic-libtoxcore-0.2.8/bin/tox-bootstrapd
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pj55zpwkrpzzrh2pr715d0x8zgqvl9ic-libtoxcore-0.2.8/lib  /nix/store/pj55zpwkrpzzrh2pr715d0x8zgqvl9ic-libtoxcore-0.2.8/bin
patching script interpreter paths in /nix/store/pj55zpwkrpzzrh2pr715d0x8zgqvl9ic-libtoxcore-0.2.8
/nix/store/pj55zpwkrpzzrh2pr715d0x8zgqvl9ic-libtoxcore-0.2.8
```
