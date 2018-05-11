From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.0.20180503 -> 2.1
Date: Fri, 11 May 2018 11:59:08 +0000
Message-ID: <40341.c388343452@nixpkgs.nixlore.dev>
In-Reply-To: <40341@nixpkgs.nixlore.dev>
References: <40341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40341#issuecomment-388343452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40341&attempt_id=1baa798d-4273-462c-863a-20066e695652)

Attempted: miniupnpd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/0ayx78mrk1m2qf45l5qr6yjpi4ax7rzd-miniupnpd-2.1
/nix/store/0ayx78mrk1m2qf45l5qr6yjpi4ax7rzd-miniupnpd-2.1/etc/init.d/miniupnpd: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/0ayx78mrk1m2qf45l5qr6yjpi4ax7rzd-miniupnpd-2.1/etc/miniupnpd/miniupnpd_functions.sh: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/0ayx78mrk1m2qf45l5qr6yjpi4ax7rzd-miniupnpd-2.1/etc/miniupnpd/ip6tables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/0ayx78mrk1m2qf45l5qr6yjpi4ax7rzd-miniupnpd-2.1/etc/miniupnpd/ip6tables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/0ayx78mrk1m2qf45l5qr6yjpi4ax7rzd-miniupnpd-2.1/etc/miniupnpd/iptables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/0ayx78mrk1m2qf45l5qr6yjpi4ax7rzd-miniupnpd-2.1/etc/miniupnpd/iptables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/0ayx78mrk1m2qf45l5qr6yjpi4ax7rzd-miniupnpd-2.1...
moving /nix/store/0ayx78mrk1m2qf45l5qr6yjpi4ax7rzd-miniupnpd-2.1/sbin/* to /nix/store/0ayx78mrk1m2qf45l5qr6yjpi4ax7rzd-miniupnpd-2.1/bin
/nix/store/0ayx78mrk1m2qf45l5qr6yjpi4ax7rzd-miniupnpd-2.1
```
