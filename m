From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 3.0.0 -> 3.0.1
Date: Fri, 08 Jun 2018 11:04:39 +0000
Message-ID: <41672.c395727957@nixpkgs.nixlore.dev>
In-Reply-To: <41672@nixpkgs.nixlore.dev>
References: <41672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41672#issuecomment-395727957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41672&attempt_id=3b1a1baf-81d2-4c83-8130-04a7c1efc1c6)

Attempted: lxc

Partial log (click to expand)
```
/nix/store/wxlzb7hsw055v02f5yn9nplqa7v9npcl-lxc-3.0.1/share/lxc/hooks/dhclient-script: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/wxlzb7hsw055v02f5yn9nplqa7v9npcl-lxc-3.0.1/share/lxc/hooks/dhclient: interpreter directive changed from " /bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/wxlzb7hsw055v02f5yn9nplqa7v9npcl-lxc-3.0.1/share/lxc/hooks/squid-deb-proxy-client: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/wxlzb7hsw055v02f5yn9nplqa7v9npcl-lxc-3.0.1/share/lxc/hooks/nvidia: interpreter directive changed from " /bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/wxlzb7hsw055v02f5yn9nplqa7v9npcl-lxc-3.0.1/libexec/lxc/lxc-containers: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/wxlzb7hsw055v02f5yn9nplqa7v9npcl-lxc-3.0.1/libexec/lxc/lxc-net: interpreter directive changed from "/bin/sh -" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh -"
/nix/store/wxlzb7hsw055v02f5yn9nplqa7v9npcl-lxc-3.0.1/bin/lxc-checkconfig: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/wxlzb7hsw055v02f5yn9nplqa7v9npcl-lxc-3.0.1/bin/lxc-update-config: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/wxlzb7hsw055v02f5yn9nplqa7v9npcl-lxc-3.0.1...
moving /nix/store/wxlzb7hsw055v02f5yn9nplqa7v9npcl-lxc-3.0.1/sbin/* to /nix/store/wxlzb7hsw055v02f5yn9nplqa7v9npcl-lxc-3.0.1/bin
```
