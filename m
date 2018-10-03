From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] thunderbird: 52.9.0 -> 60, thunderbird-bin: 52.9.0 -> 60
Date: Wed, 03 Oct 2018 14:56:53 +0000
Message-ID: <47761.c426668765@nixpkgs.nixlore.dev>
In-Reply-To: <47761@nixpkgs.nixlore.dev>
References: <47761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47761#issuecomment-426668765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47761&attempt_id=4b1530df-a39a-46bf-a7be-11244e6c5b7c)

Attempted: thunderbird

The following builds were skipped because they don't evaluate on aarch64-linux: thunderbird-bin

Partial log (click to expand)
```
shrinking /nix/store/yvfpa2xdizpkny6nq9kwyqa1mgy9lr9b-thunderbird-60.2.1/lib/thunderbird/libldif60.so
shrinking /nix/store/yvfpa2xdizpkny6nq9kwyqa1mgy9lr9b-thunderbird-60.2.1/lib/thunderbird/libprldap60.so
shrinking /nix/store/yvfpa2xdizpkny6nq9kwyqa1mgy9lr9b-thunderbird-60.2.1/lib/thunderbird/pingsender
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yvfpa2xdizpkny6nq9kwyqa1mgy9lr9b-thunderbird-60.2.1/lib  /nix/store/yvfpa2xdizpkny6nq9kwyqa1mgy9lr9b-thunderbird-60.2.1/bin
patching script interpreter paths in /nix/store/yvfpa2xdizpkny6nq9kwyqa1mgy9lr9b-thunderbird-60.2.1
checking for references to /build in /nix/store/yvfpa2xdizpkny6nq9kwyqa1mgy9lr9b-thunderbird-60.2.1...
running install tests
 Thunderbird 60.2.1
/nix/store/yvfpa2xdizpkny6nq9kwyqa1mgy9lr9b-thunderbird-60.2.1
```
