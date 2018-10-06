From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [backport] Miniupnpd and bittorrent improvements (#46443)
Date: Sat, 06 Oct 2018 04:55:26 +0000
Message-ID: <47956.c427546335@nixpkgs.nixlore.dev>
In-Reply-To: <47956@nixpkgs.nixlore.dev>
References: <47956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47956#issuecomment-427546335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47956&attempt_id=d23268ff-f7d3-4e9d-b5bb-4ee071584e88)

Attempted: miniupnpd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/sfn8zwgfz0h3hiq4gj5imniyn6wr7c03-miniupnpd-2.1
/nix/store/sfn8zwgfz0h3hiq4gj5imniyn6wr7c03-miniupnpd-2.1/etc/init.d/miniupnpd: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sfn8zwgfz0h3hiq4gj5imniyn6wr7c03-miniupnpd-2.1/etc/miniupnpd/iptables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sfn8zwgfz0h3hiq4gj5imniyn6wr7c03-miniupnpd-2.1/etc/miniupnpd/miniupnpd_functions.sh: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sfn8zwgfz0h3hiq4gj5imniyn6wr7c03-miniupnpd-2.1/etc/miniupnpd/iptables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sfn8zwgfz0h3hiq4gj5imniyn6wr7c03-miniupnpd-2.1/etc/miniupnpd/ip6tables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sfn8zwgfz0h3hiq4gj5imniyn6wr7c03-miniupnpd-2.1/etc/miniupnpd/ip6tables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sfn8zwgfz0h3hiq4gj5imniyn6wr7c03-miniupnpd-2.1...
moving /nix/store/sfn8zwgfz0h3hiq4gj5imniyn6wr7c03-miniupnpd-2.1/sbin/* to /nix/store/sfn8zwgfz0h3hiq4gj5imniyn6wr7c03-miniupnpd-2.1/bin
/nix/store/sfn8zwgfz0h3hiq4gj5imniyn6wr7c03-miniupnpd-2.1
```
