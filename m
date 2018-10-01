From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipes: init at 20180930
Date: Mon, 01 Oct 2018 02:26:00 +0000
Message-ID: <47551.c425773992@nixpkgs.nixlore.dev>
In-Reply-To: <47551@nixpkgs.nixlore.dev>
References: <47551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47551#issuecomment-425773992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47551&attempt_id=4ff71319-d728-45bf-a640-051993b20e5e)

Attempted: snipes

Partial log (click to expand)
```
                                        ^
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/32naqwds17facx1j9p9m8aq81462r6ah-snipes-20180930
shrinking /nix/store/32naqwds17facx1j9p9m8aq81462r6ah-snipes-20180930/bin/snipes
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/32naqwds17facx1j9p9m8aq81462r6ah-snipes-20180930/bin
patching script interpreter paths in /nix/store/32naqwds17facx1j9p9m8aq81462r6ah-snipes-20180930
checking for references to /build in /nix/store/32naqwds17facx1j9p9m8aq81462r6ah-snipes-20180930...
/nix/store/32naqwds17facx1j9p9m8aq81462r6ah-snipes-20180930
```
