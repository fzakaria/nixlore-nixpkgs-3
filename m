From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.0.20180222 -> 2.0.20180410
Date: Thu, 12 Apr 2018 12:41:20 +0000
Message-ID: <38843.c380791055@nixpkgs.nixlore.dev>
In-Reply-To: <38843@nixpkgs.nixlore.dev>
References: <38843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38843#issuecomment-380791055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38843&attempt_id=9c80dbdb-5efc-4e24-837d-f1abcfb60e2b)

Attempted: miniupnpd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/myz4991mdgiwwam4av6jnri1xhd97ai7-miniupnpd-2.0.20180410
/nix/store/myz4991mdgiwwam4av6jnri1xhd97ai7-miniupnpd-2.0.20180410/etc/miniupnpd/ip6tables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/myz4991mdgiwwam4av6jnri1xhd97ai7-miniupnpd-2.0.20180410/etc/miniupnpd/miniupnpd_functions.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/myz4991mdgiwwam4av6jnri1xhd97ai7-miniupnpd-2.0.20180410/etc/miniupnpd/ip6tables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/myz4991mdgiwwam4av6jnri1xhd97ai7-miniupnpd-2.0.20180410/etc/miniupnpd/iptables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/myz4991mdgiwwam4av6jnri1xhd97ai7-miniupnpd-2.0.20180410/etc/miniupnpd/iptables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/myz4991mdgiwwam4av6jnri1xhd97ai7-miniupnpd-2.0.20180410/etc/init.d/miniupnpd: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-miniupnpd-2.0.20180410.drv-0 in /nix/store/myz4991mdgiwwam4av6jnri1xhd97ai7-miniupnpd-2.0.20180410...
moving /nix/store/myz4991mdgiwwam4av6jnri1xhd97ai7-miniupnpd-2.0.20180410/sbin/* to /nix/store/myz4991mdgiwwam4av6jnri1xhd97ai7-miniupnpd-2.0.20180410/bin
/nix/store/myz4991mdgiwwam4av6jnri1xhd97ai7-miniupnpd-2.0.20180410
```
