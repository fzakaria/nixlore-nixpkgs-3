From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.15.1 -> 1.16
Date: Mon, 26 Feb 2018 08:55:18 +0000
Message-ID: <35657.c368430832@nixpkgs.nixlore.dev>
In-Reply-To: <35657@nixpkgs.nixlore.dev>
References: <35657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35657#issuecomment-368430832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35657&attempt_id=c3f48133-d33b-4ad4-871c-06593d8ffe6c)

Partial log (click to expand)
```
 chmod +x '/nix/store/k9mfswsyqi8yh7ym7qmb31p0873gc8mk-automake-1.16/share/automake-1.16/tap-driver.sh'
make[2]: Leaving directory '/build/automake-1.16'
make[1]: Leaving directory '/build/automake-1.16'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k9mfswsyqi8yh7ym7qmb31p0873gc8mk-automake-1.16
gzipping man pages under /nix/store/k9mfswsyqi8yh7ym7qmb31p0873gc8mk-automake-1.16/share/man/
strip is /nix/store/ggjc1mfsicyq31xlg5d51hl9lc21wxnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k9mfswsyqi8yh7ym7qmb31p0873gc8mk-automake-1.16/bin
checking for references to /build in /nix/store/k9mfswsyqi8yh7ym7qmb31p0873gc8mk-automake-1.16...
/nix/store/k9mfswsyqi8yh7ym7qmb31p0873gc8mk-automake-1.16
```
