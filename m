From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-settings-daemon: 1.20.1 -> 1.20.3
Date: Thu, 14 Jun 2018 09:57:45 +0000
Message-ID: <41985.c397240496@nixpkgs.nixlore.dev>
In-Reply-To: <41985@nixpkgs.nixlore.dev>
References: <41985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41985#issuecomment-397240496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41985&attempt_id=3eef84c2-0f48-4b4e-a2a4-44944c197413)

Attempted: mate.mate-settings-daemon

Partial log (click to expand)
```
shrinking /nix/store/3fwq7zifdaj3jjxwrxasv6piwym0sr8r-mate-settings-daemon-1.20.3/lib/mate-settings-daemon/liba11y-keyboard.so
shrinking /nix/store/3fwq7zifdaj3jjxwrxasv6piwym0sr8r-mate-settings-daemon-1.20.3/libexec/.mate-settings-daemon-wrapped
shrinking /nix/store/3fwq7zifdaj3jjxwrxasv6piwym0sr8r-mate-settings-daemon-1.20.3/libexec/.msd-datetime-mechanism-wrapped
shrinking /nix/store/3fwq7zifdaj3jjxwrxasv6piwym0sr8r-mate-settings-daemon-1.20.3/libexec/.msd-locate-pointer-wrapped
gzipping man pages under /nix/store/3fwq7zifdaj3jjxwrxasv6piwym0sr8r-mate-settings-daemon-1.20.3/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3fwq7zifdaj3jjxwrxasv6piwym0sr8r-mate-settings-daemon-1.20.3/lib  /nix/store/3fwq7zifdaj3jjxwrxasv6piwym0sr8r-mate-settings-daemon-1.20.3/libexec
patching script interpreter paths in /nix/store/3fwq7zifdaj3jjxwrxasv6piwym0sr8r-mate-settings-daemon-1.20.3
checking for references to /build in /nix/store/3fwq7zifdaj3jjxwrxasv6piwym0sr8r-mate-settings-daemon-1.20.3...
/nix/store/3fwq7zifdaj3jjxwrxasv6piwym0sr8r-mate-settings-daemon-1.20.3
```
