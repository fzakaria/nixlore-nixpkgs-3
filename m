From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.0.20180410 -> 2.0.20180422
Date: Mon, 30 Apr 2018 22:03:52 +0000
Message-ID: <39760.c385542586@nixpkgs.nixlore.dev>
In-Reply-To: <39760@nixpkgs.nixlore.dev>
References: <39760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39760#issuecomment-385542586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39760&attempt_id=d2cb6795-329a-41b7-ae1b-768ff97be01c)

Attempted: miniupnpd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/c5n3bv2sh1xaq84dn0hmjzv0zplln847-miniupnpd-2.0.20180422
/nix/store/c5n3bv2sh1xaq84dn0hmjzv0zplln847-miniupnpd-2.0.20180422/etc/miniupnpd/iptables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/c5n3bv2sh1xaq84dn0hmjzv0zplln847-miniupnpd-2.0.20180422/etc/miniupnpd/iptables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/c5n3bv2sh1xaq84dn0hmjzv0zplln847-miniupnpd-2.0.20180422/etc/miniupnpd/ip6tables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/c5n3bv2sh1xaq84dn0hmjzv0zplln847-miniupnpd-2.0.20180422/etc/miniupnpd/ip6tables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/c5n3bv2sh1xaq84dn0hmjzv0zplln847-miniupnpd-2.0.20180422/etc/miniupnpd/miniupnpd_functions.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/c5n3bv2sh1xaq84dn0hmjzv0zplln847-miniupnpd-2.0.20180422/etc/init.d/miniupnpd: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/c5n3bv2sh1xaq84dn0hmjzv0zplln847-miniupnpd-2.0.20180422...
moving /nix/store/c5n3bv2sh1xaq84dn0hmjzv0zplln847-miniupnpd-2.0.20180422/sbin/* to /nix/store/c5n3bv2sh1xaq84dn0hmjzv0zplln847-miniupnpd-2.0.20180422/bin
/nix/store/c5n3bv2sh1xaq84dn0hmjzv0zplln847-miniupnpd-2.0.20180422
```
