From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arx-libertatis: 2017-10-30 -> 2018-08-26
Date: Tue, 04 Sep 2018 12:30:51 +0000
Message-ID: <46039.c418349169@nixpkgs.nixlore.dev>
In-Reply-To: <46039@nixpkgs.nixlore.dev>
References: <46039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46039#issuecomment-418349169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46039&attempt_id=2b6a4036-f6d7-48c9-9f0a-32b76876385c)

Attempted: arx-libertatis

Partial log (click to expand)
```
shrinking /nix/store/ns11jfbcmr0rfqs84gxxf882fz07yzbi-arx-libertatis-2018-08-26/bin/arx
shrinking /nix/store/ns11jfbcmr0rfqs84gxxf882fz07yzbi-arx-libertatis-2018-08-26/bin/arxunpak
shrinking /nix/store/ns11jfbcmr0rfqs84gxxf882fz07yzbi-arx-libertatis-2018-08-26/lib/libArxIO.so.1.1.9999.9999
gzipping man pages under /nix/store/ns11jfbcmr0rfqs84gxxf882fz07yzbi-arx-libertatis-2018-08-26/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ns11jfbcmr0rfqs84gxxf882fz07yzbi-arx-libertatis-2018-08-26/lib  /nix/store/ns11jfbcmr0rfqs84gxxf882fz07yzbi-arx-libertatis-2018-08-26/bin
patching script interpreter paths in /nix/store/ns11jfbcmr0rfqs84gxxf882fz07yzbi-arx-libertatis-2018-08-26
/nix/store/ns11jfbcmr0rfqs84gxxf882fz07yzbi-arx-libertatis-2018-08-26/bin/arx-install-data: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ns11jfbcmr0rfqs84gxxf882fz07yzbi-arx-libertatis-2018-08-26...
/nix/store/ns11jfbcmr0rfqs84gxxf882fz07yzbi-arx-libertatis-2018-08-26
```
