From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeyboard-config: enable xkb rules symlink
Date: Thu, 17 May 2018 02:13:44 +0000
Message-ID: <40625.c389722440@nixpkgs.nixlore.dev>
In-Reply-To: <40625@nixpkgs.nixlore.dev>
References: <40625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40625#issuecomment-389722440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40625&attempt_id=a9c63251-e06b-4889-a2a1-a12c50571ecb)

Attempted: xkeyboard_config

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/lv7rmcghnb310n4sry3mkv5sksp96df5-xkeyboard-config-2.22/share/pkgconfig'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 xkeyboard-config.pc '/nix/store/lv7rmcghnb310n4sry3mkv5sksp96df5-xkeyboard-config-2.22/share/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-xkeyboard-config-2.22.drv-0/xkeyboard-config-2.22'
make[1]: Leaving directory '/private/tmp/nix-build-xkeyboard-config-2.22.drv-0/xkeyboard-config-2.22'
propagating requisites
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lv7rmcghnb310n4sry3mkv5sksp96df5-xkeyboard-config-2.22/lib
patching script interpreter paths in /nix/store/lv7rmcghnb310n4sry3mkv5sksp96df5-xkeyboard-config-2.22
```
