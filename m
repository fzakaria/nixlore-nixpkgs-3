From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.0.20180422 -> 2.0.20180503
Date: Mon, 07 May 2018 08:55:19 +0000
Message-ID: <40086.c387002420@nixpkgs.nixlore.dev>
In-Reply-To: <40086@nixpkgs.nixlore.dev>
References: <40086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40086#issuecomment-387002420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40086&attempt_id=244d4221-7a17-487a-a93f-4c01e71f5c4a)

Attempted: miniupnpd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/dlgpd4fxsnqsnwmshsfys40y6l0km6gx-miniupnpd-2.0.20180503
/nix/store/dlgpd4fxsnqsnwmshsfys40y6l0km6gx-miniupnpd-2.0.20180503/etc/miniupnpd/iptables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/dlgpd4fxsnqsnwmshsfys40y6l0km6gx-miniupnpd-2.0.20180503/etc/miniupnpd/iptables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/dlgpd4fxsnqsnwmshsfys40y6l0km6gx-miniupnpd-2.0.20180503/etc/miniupnpd/ip6tables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/dlgpd4fxsnqsnwmshsfys40y6l0km6gx-miniupnpd-2.0.20180503/etc/miniupnpd/ip6tables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/dlgpd4fxsnqsnwmshsfys40y6l0km6gx-miniupnpd-2.0.20180503/etc/miniupnpd/miniupnpd_functions.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/dlgpd4fxsnqsnwmshsfys40y6l0km6gx-miniupnpd-2.0.20180503/etc/init.d/miniupnpd: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/dlgpd4fxsnqsnwmshsfys40y6l0km6gx-miniupnpd-2.0.20180503...
moving /nix/store/dlgpd4fxsnqsnwmshsfys40y6l0km6gx-miniupnpd-2.0.20180503/sbin/* to /nix/store/dlgpd4fxsnqsnwmshsfys40y6l0km6gx-miniupnpd-2.0.20180503/bin
/nix/store/dlgpd4fxsnqsnwmshsfys40y6l0km6gx-miniupnpd-2.0.20180503
```
