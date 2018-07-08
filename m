From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.1 -> 2.1.20180706
Date: Sun, 08 Jul 2018 06:35:30 +0000
Message-ID: <43186.c403266137@nixpkgs.nixlore.dev>
In-Reply-To: <43186@nixpkgs.nixlore.dev>
References: <43186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43186#issuecomment-403266137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43186&attempt_id=536c94e7-974e-4dfc-b1c4-3bf4b2c82fc6)

Attempted: miniupnpd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/hiq8a0550y28nfzh8n53mjhcmhx7iv16-miniupnpd-2.1.20180706
/nix/store/hiq8a0550y28nfzh8n53mjhcmhx7iv16-miniupnpd-2.1.20180706/etc/init.d/miniupnpd: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/hiq8a0550y28nfzh8n53mjhcmhx7iv16-miniupnpd-2.1.20180706/etc/miniupnpd/miniupnpd_functions.sh: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/hiq8a0550y28nfzh8n53mjhcmhx7iv16-miniupnpd-2.1.20180706/etc/miniupnpd/ip6tables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/hiq8a0550y28nfzh8n53mjhcmhx7iv16-miniupnpd-2.1.20180706/etc/miniupnpd/ip6tables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/hiq8a0550y28nfzh8n53mjhcmhx7iv16-miniupnpd-2.1.20180706/etc/miniupnpd/iptables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/hiq8a0550y28nfzh8n53mjhcmhx7iv16-miniupnpd-2.1.20180706/etc/miniupnpd/iptables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hiq8a0550y28nfzh8n53mjhcmhx7iv16-miniupnpd-2.1.20180706...
moving /nix/store/hiq8a0550y28nfzh8n53mjhcmhx7iv16-miniupnpd-2.1.20180706/sbin/* to /nix/store/hiq8a0550y28nfzh8n53mjhcmhx7iv16-miniupnpd-2.1.20180706/bin
/nix/store/hiq8a0550y28nfzh8n53mjhcmhx7iv16-miniupnpd-2.1.20180706
```
