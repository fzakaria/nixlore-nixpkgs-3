From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen: 4.8.2 -> 4.8.3
Date: Tue, 06 Mar 2018 20:18:06 +0000
Message-ID: <36388.c370913962@nixpkgs.nixlore.dev>
In-Reply-To: <36388@nixpkgs.nixlore.dev>
References: <36388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36388#issuecomment-370913962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36388&attempt_id=3e9a7af3-8156-429e-8067-0db058896e5d)

Partial log (click to expand)
```
/nix/store/kbinyg3zcrpn4piaqvws92kb6p9m71xk-xen-4.8.3/sbin/xen-ringwatch: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/kbinyg3zcrpn4piaqvws92kb6p9m71xk-xen-4.8.3/sbin/xen-bugtool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/kbinyg3zcrpn4piaqvws92kb6p9m71xk-xen-4.8.3/lib/xen/bin/xendomains: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-xen-4.8.3.drv-0 in /nix/store/kbinyg3zcrpn4piaqvws92kb6p9m71xk-xen-4.8.3...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
moving /nix/store/kbinyg3zcrpn4piaqvws92kb6p9m71xk-xen-4.8.3/sbin/* to /nix/store/kbinyg3zcrpn4piaqvws92kb6p9m71xk-xen-4.8.3/bin
error: build of ‘/nix/store/dwyfg793bys25nx2x384qj41nq18h3rr-xen-4.8.3.drv’ failed
```
