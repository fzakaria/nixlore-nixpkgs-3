From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: 1.5 -> 1.6
Date: Thu, 19 Jul 2018 00:36:39 +0000
Message-ID: <43719.c406116712@nixpkgs.nixlore.dev>
In-Reply-To: <43719@nixpkgs.nixlore.dev>
References: <43719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43719#issuecomment-406116712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43719&attempt_id=3c6bf2c4-e495-4c99-b52c-6a4a1b31d61f)

Attempted: npth, gnupg

Partial log (click to expand)
```
gzipping man pages under /nix/store/2yjpimch5vgx1604i2xhdw7vwpajcmw8-gnupg-2.2.8/share/man/
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2yjpimch5vgx1604i2xhdw7vwpajcmw8-gnupg-2.2.8/lib  /nix/store/2yjpimch5vgx1604i2xhdw7vwpajcmw8-gnupg-2.2.8/libexec  /nix/store/2yjpimch5vgx1604i2xhdw7vwpajcmw8-gnupg-2.2.8/bin  /nix/store/2yjpimch5vgx1604i2xhdw7vwpajcmw8-gnupg-2.2.8/sbin
patching script interpreter paths in /nix/store/2yjpimch5vgx1604i2xhdw7vwpajcmw8-gnupg-2.2.8
/nix/store/2yjpimch5vgx1604i2xhdw7vwpajcmw8-gnupg-2.2.8/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/sh"
/nix/store/2yjpimch5vgx1604i2xhdw7vwpajcmw8-gnupg-2.2.8/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2yjpimch5vgx1604i2xhdw7vwpajcmw8-gnupg-2.2.8...
moving /nix/store/2yjpimch5vgx1604i2xhdw7vwpajcmw8-gnupg-2.2.8/sbin/* to /nix/store/2yjpimch5vgx1604i2xhdw7vwpajcmw8-gnupg-2.2.8/bin
/nix/store/rc7x72wm6r6wkcnhwlmfaggya1d06jsn-npth-1.6
/nix/store/2yjpimch5vgx1604i2xhdw7vwpajcmw8-gnupg-2.2.8
```
