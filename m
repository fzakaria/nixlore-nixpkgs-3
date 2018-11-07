From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: 1.5.1 -> 2.0.0
Date: Wed, 07 Nov 2018 21:43:24 +0000
Message-ID: <49886.c436788090@nixpkgs.nixlore.dev>
In-Reply-To: <49886@nixpkgs.nixlore.dev>
References: <49886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49886#issuecomment-436788090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49886&attempt_id=4fbf2c8e-74aa-43a4-8833-433d49808262)

Attempted: virtmanager

Partial log (click to expand)
```
/nix/store/q2z76gnlwpy8b2rikvdv375mpcy4sqmz-virt-manager-2.0.0/share/virt-manager/virt-install: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3"
/nix/store/q2z76gnlwpy8b2rikvdv375mpcy4sqmz-virt-manager-2.0.0/share/virt-manager/virt-manager: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3"
/nix/store/q2z76gnlwpy8b2rikvdv375mpcy4sqmz-virt-manager-2.0.0/share/virt-manager/virt-convert: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3"
/nix/store/q2z76gnlwpy8b2rikvdv375mpcy4sqmz-virt-manager-2.0.0/bin/.virt-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/q2z76gnlwpy8b2rikvdv375mpcy4sqmz-virt-manager-2.0.0/bin/.virt-convert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/q2z76gnlwpy8b2rikvdv375mpcy4sqmz-virt-manager-2.0.0/bin/.virt-clone-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/q2z76gnlwpy8b2rikvdv375mpcy4sqmz-virt-manager-2.0.0/bin/.virt-xml-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/q2z76gnlwpy8b2rikvdv375mpcy4sqmz-virt-manager-2.0.0/bin/.virt-manager-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/q2z76gnlwpy8b2rikvdv375mpcy4sqmz-virt-manager-2.0.0...
/nix/store/q2z76gnlwpy8b2rikvdv375mpcy4sqmz-virt-manager-2.0.0
```
