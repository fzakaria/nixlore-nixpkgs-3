From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2017.12.23 -> 2018.05.09
Date: Fri, 11 May 2018 06:46:54 +0000
Message-ID: <40316.c388276440@nixpkgs.nixlore.dev>
In-Reply-To: <40316@nixpkgs.nixlore.dev>
References: <40316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40316#issuecomment-388276440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40316&attempt_id=ff600c71-188d-400f-9cf7-91809e1fe628)

Attempted: wireless-regdb

Partial log (click to expand)
```
install -m 755 -d /nix/store/xi0x7a17y2s1dx1wh8x29hv2j7ykhpl5-wireless-regdb-2018.05.09//share/man//man5/
install -m 644 -t /nix/store/xi0x7a17y2s1dx1wh8x29hv2j7ykhpl5-wireless-regdb-2018.05.09//share/man//man5/ regulatory.bin.5.gz regulatory.db.5.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xi0x7a17y2s1dx1wh8x29hv2j7ykhpl5-wireless-regdb-2018.05.09
gzipping man pages under /nix/store/xi0x7a17y2s1dx1wh8x29hv2j7ykhpl5-wireless-regdb-2018.05.09/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xi0x7a17y2s1dx1wh8x29hv2j7ykhpl5-wireless-regdb-2018.05.09/lib
patching script interpreter paths in /nix/store/xi0x7a17y2s1dx1wh8x29hv2j7ykhpl5-wireless-regdb-2018.05.09
checking for references to /build in /nix/store/xi0x7a17y2s1dx1wh8x29hv2j7ykhpl5-wireless-regdb-2018.05.09...
/nix/store/xi0x7a17y2s1dx1wh8x29hv2j7ykhpl5-wireless-regdb-2018.05.09
```
