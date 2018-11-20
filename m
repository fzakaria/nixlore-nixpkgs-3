From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgconf: init at 1.5.4
Date: Tue, 20 Nov 2018 16:02:08 +0000
Message-ID: <50771.c440326418@nixpkgs.nixlore.dev>
In-Reply-To: <50771@nixpkgs.nixlore.dev>
References: <50771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50771#issuecomment-440326418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50771&attempt_id=bf8a705b-6fd5-4aba-9a57-c79d9623a932)

Attempted: pkgconf

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/27d287bsvamhyxdpwff5la363w366rgi-pkgconf-1.5.4
shrinking /nix/store/27d287bsvamhyxdpwff5la363w366rgi-pkgconf-1.5.4/bin/pkgconf
shrinking /nix/store/27d287bsvamhyxdpwff5la363w366rgi-pkgconf-1.5.4/lib/libpkgconf.so.3.0.0
gzipping man pages under /nix/store/27d287bsvamhyxdpwff5la363w366rgi-pkgconf-1.5.4/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/27d287bsvamhyxdpwff5la363w366rgi-pkgconf-1.5.4/lib  /nix/store/27d287bsvamhyxdpwff5la363w366rgi-pkgconf-1.5.4/bin
patching script interpreter paths in /nix/store/27d287bsvamhyxdpwff5la363w366rgi-pkgconf-1.5.4
checking for references to /build in /nix/store/27d287bsvamhyxdpwff5la363w366rgi-pkgconf-1.5.4...
/nix/store/27d287bsvamhyxdpwff5la363w366rgi-pkgconf-1.5.4
```
