From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.56 -> 21.57
Date: Wed, 03 Oct 2018 18:13:40 +0000
Message-ID: <47787.c426740673@nixpkgs.nixlore.dev>
In-Reply-To: <47787@nixpkgs.nixlore.dev>
References: <47787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47787#issuecomment-426740673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47787&attempt_id=e93ad096-6dfd-46b6-a299-d1abfbd7ac9b)

Attempted: hwinfo

Partial log (click to expand)
```
shrinking /nix/store/0m93rkhizqnfbins3hwbn7db4wmsw54k-hwinfo-21.57/bin/mk_isdnhwdb
shrinking /nix/store/0m93rkhizqnfbins3hwbn7db4wmsw54k-hwinfo-21.57/bin/check_hd
shrinking /nix/store/0m93rkhizqnfbins3hwbn7db4wmsw54k-hwinfo-21.57/bin/hwinfo
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0m93rkhizqnfbins3hwbn7db4wmsw54k-hwinfo-21.57/lib  /nix/store/0m93rkhizqnfbins3hwbn7db4wmsw54k-hwinfo-21.57/bin
patching script interpreter paths in /nix/store/0m93rkhizqnfbins3hwbn7db4wmsw54k-hwinfo-21.57
/nix/store/0m93rkhizqnfbins3hwbn7db4wmsw54k-hwinfo-21.57/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/0m93rkhizqnfbins3hwbn7db4wmsw54k-hwinfo-21.57/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/0m93rkhizqnfbins3hwbn7db4wmsw54k-hwinfo-21.57...
/nix/store/0m93rkhizqnfbins3hwbn7db4wmsw54k-hwinfo-21.57
```
