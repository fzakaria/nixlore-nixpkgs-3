From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: 5.124 -> 5.125
Date: Sat, 31 Mar 2018 23:16:38 +0000
Message-ID: <38265.c377730253@nixpkgs.nixlore.dev>
In-Reply-To: <38265@nixpkgs.nixlore.dev>
References: <38265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38265#issuecomment-377730253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38265&attempt_id=e3aa4583-54ca-4e88-a587-24489a60bc1a)

Attempted: byobu

Partial log (click to expand)
```
/nix/store/x154v5im1w1jjg5cr32h7bdan7azpbwr-byobu-5.125/lib/byobu/color: interpreter directive changed from "/bin/sh -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh -e"
/nix/store/x154v5im1w1jjg5cr32h7bdan7azpbwr-byobu-5.125/lib/byobu/cpu_temp: interpreter directive changed from "/bin/sh -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh -e"
/nix/store/x154v5im1w1jjg5cr32h7bdan7azpbwr-byobu-5.125/lib/byobu/cpu_freq: interpreter directive changed from "/bin/sh -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh -e"
/nix/store/x154v5im1w1jjg5cr32h7bdan7azpbwr-byobu-5.125/lib/byobu/cpu_count: interpreter directive changed from "/bin/sh -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh -e"
/nix/store/x154v5im1w1jjg5cr32h7bdan7azpbwr-byobu-5.125/lib/byobu/battery: interpreter directive changed from "/bin/sh -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh -e"
/nix/store/x154v5im1w1jjg5cr32h7bdan7azpbwr-byobu-5.125/lib/byobu/arch: interpreter directive changed from "/bin/sh -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh -e"
/nix/store/x154v5im1w1jjg5cr32h7bdan7azpbwr-byobu-5.125/lib/byobu/apport: interpreter directive changed from "/bin/sh -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh -e"
/nix/store/x154v5im1w1jjg5cr32h7bdan7azpbwr-byobu-5.125/share/byobu/tests/byobu-time-notifications: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/x154v5im1w1jjg5cr32h7bdan7azpbwr-byobu-5.125...
/nix/store/x154v5im1w1jjg5cr32h7bdan7azpbwr-byobu-5.125
```
