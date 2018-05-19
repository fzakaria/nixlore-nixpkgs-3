From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WireGuard: Make tools available on other platforms
Date: Sat, 19 May 2018 09:43:57 +0000
Message-ID: <40744.c390393282@nixpkgs.nixlore.dev>
In-Reply-To: <40744@nixpkgs.nixlore.dev>
References: <40744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40744#issuecomment-390393282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40744&attempt_id=0db97092-2103-45bf-bce4-c331395541a6)

Attempted: wireguard-tools

Partial log (click to expand)
```
'man/wg-quick.8' -> '/nix/store/zq420gh8qgrnsgfr1f1zgh2ckin8g9bk-wireguard-tools-0.0.20180514//share/man/man8/wg-quick.8'
'completion/wg-quick.bash-completion' -> '/nix/store/zq420gh8qgrnsgfr1f1zgh2ckin8g9bk-wireguard-tools-0.0.20180514//share/bash-completion/completions/wg-quick'
make: Leaving directory '/private/tmp/nix-build-wireguard-tools-0.0.20180514.drv-0/WireGuard-0.0.20180514/src/tools'
post-installation fixup
gzipping man pages under /nix/store/zq420gh8qgrnsgfr1f1zgh2ckin8g9bk-wireguard-tools-0.0.20180514/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zq420gh8qgrnsgfr1f1zgh2ckin8g9bk-wireguard-tools-0.0.20180514/bin
patching script interpreter paths in /nix/store/zq420gh8qgrnsgfr1f1zgh2ckin8g9bk-wireguard-tools-0.0.20180514
/nix/store/zq420gh8qgrnsgfr1f1zgh2ckin8g9bk-wireguard-tools-0.0.20180514/bin/wg-quick: interpreter directive changed from "/usr/local/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/zq420gh8qgrnsgfr1f1zgh2ckin8g9bk-wireguard-tools-0.0.20180514
```
