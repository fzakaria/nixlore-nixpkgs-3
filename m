From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WireGuard: Make tools available on other platforms
Date: Sat, 19 May 2018 09:43:43 +0000
Message-ID: <40744.c390393269@nixpkgs.nixlore.dev>
In-Reply-To: <40744@nixpkgs.nixlore.dev>
References: <40744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40744#issuecomment-390393269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40744&attempt_id=b357c316-b16c-4d40-a9e3-df2934b8d4c6)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wd59bbhnxfp1vs79js209rx94zisg51s-wireguard-tools-0.0.20180514
shrinking /nix/store/wd59bbhnxfp1vs79js209rx94zisg51s-wireguard-tools-0.0.20180514/bin/wg
gzipping man pages under /nix/store/wd59bbhnxfp1vs79js209rx94zisg51s-wireguard-tools-0.0.20180514/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wd59bbhnxfp1vs79js209rx94zisg51s-wireguard-tools-0.0.20180514/lib  /nix/store/wd59bbhnxfp1vs79js209rx94zisg51s-wireguard-tools-0.0.20180514/bin
patching script interpreter paths in /nix/store/wd59bbhnxfp1vs79js209rx94zisg51s-wireguard-tools-0.0.20180514
/nix/store/wd59bbhnxfp1vs79js209rx94zisg51s-wireguard-tools-0.0.20180514/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/wd59bbhnxfp1vs79js209rx94zisg51s-wireguard-tools-0.0.20180514...
/nix/store/wd59bbhnxfp1vs79js209rx94zisg51s-wireguard-tools-0.0.20180514
```
