From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.0.20180422 -> 2.0.20180503
Date: Mon, 07 May 2018 08:55:52 +0000
Message-ID: <40086.c387002543@nixpkgs.nixlore.dev>
In-Reply-To: <40086@nixpkgs.nixlore.dev>
References: <40086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40086#issuecomment-387002543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40086&attempt_id=c4f17bb7-05cd-4055-bc6d-8bcdc3e759c3)

Attempted: miniupnpd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/sv0ka6f20gsw5s1jybrxpckkbzldyq3w-miniupnpd-2.0.20180503
/nix/store/sv0ka6f20gsw5s1jybrxpckkbzldyq3w-miniupnpd-2.0.20180503/etc/init.d/miniupnpd: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/sv0ka6f20gsw5s1jybrxpckkbzldyq3w-miniupnpd-2.0.20180503/etc/miniupnpd/miniupnpd_functions.sh: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/sv0ka6f20gsw5s1jybrxpckkbzldyq3w-miniupnpd-2.0.20180503/etc/miniupnpd/ip6tables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/sv0ka6f20gsw5s1jybrxpckkbzldyq3w-miniupnpd-2.0.20180503/etc/miniupnpd/ip6tables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/sv0ka6f20gsw5s1jybrxpckkbzldyq3w-miniupnpd-2.0.20180503/etc/miniupnpd/iptables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/sv0ka6f20gsw5s1jybrxpckkbzldyq3w-miniupnpd-2.0.20180503/etc/miniupnpd/iptables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/sv0ka6f20gsw5s1jybrxpckkbzldyq3w-miniupnpd-2.0.20180503...
moving /nix/store/sv0ka6f20gsw5s1jybrxpckkbzldyq3w-miniupnpd-2.0.20180503/sbin/* to /nix/store/sv0ka6f20gsw5s1jybrxpckkbzldyq3w-miniupnpd-2.0.20180503/bin
/nix/store/sv0ka6f20gsw5s1jybrxpckkbzldyq3w-miniupnpd-2.0.20180503
```
