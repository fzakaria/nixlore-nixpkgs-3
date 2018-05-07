From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeipmi: 1.6.1 -> 1.6.2
Date: Mon, 07 May 2018 11:20:52 +0000
Message-ID: <40108.c387034988@nixpkgs.nixlore.dev>
In-Reply-To: <40108@nixpkgs.nixlore.dev>
References: <40108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40108#issuecomment-387034988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40108&attempt_id=b1e293e1-cef2-4566-a966-f843863d950c)

Attempted: freeipmi

Partial log (click to expand)
```
/nix/store/m6znqg5jabvssj6q9dyvymijx70s1cll-freeipmi-1.6.2/sbin/ipmi-sensors-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/m6znqg5jabvssj6q9dyvymijx70s1cll-freeipmi-1.6.2/sbin/ipmi-pef-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/m6znqg5jabvssj6q9dyvymijx70s1cll-freeipmi-1.6.2/sbin/ipmi-chassis-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/m6znqg5jabvssj6q9dyvymijx70s1cll-freeipmi-1.6.2/sbin/bmc-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/m6znqg5jabvssj6q9dyvymijx70s1cll-freeipmi-1.6.2/etc/init.d/ipmiseld: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/m6znqg5jabvssj6q9dyvymijx70s1cll-freeipmi-1.6.2/etc/init.d/ipmidetectd: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/m6znqg5jabvssj6q9dyvymijx70s1cll-freeipmi-1.6.2/etc/init.d/bmc-watchdog: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/m6znqg5jabvssj6q9dyvymijx70s1cll-freeipmi-1.6.2...
moving /nix/store/m6znqg5jabvssj6q9dyvymijx70s1cll-freeipmi-1.6.2/sbin/* to /nix/store/m6znqg5jabvssj6q9dyvymijx70s1cll-freeipmi-1.6.2/bin
/nix/store/m6znqg5jabvssj6q9dyvymijx70s1cll-freeipmi-1.6.2
```
