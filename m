From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Sat, 14 Jul 2018 07:09:27 +0000
Message-ID: <37316.c405004666@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-405004666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=905a0cbb-dcec-4238-a04a-192bbef8b851)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/5fcbgljgivb1ckw0cgxl97zzrh1alxng-qutebrowser-1.4.1/share/qutebrowser/userscripts/getbib: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/5fcbgljgivb1ckw0cgxl97zzrh1alxng-qutebrowser-1.4.1/share/qutebrowser/userscripts/ripbang: interpreter directive changed from "/usr/bin/env python" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python"
/nix/store/5fcbgljgivb1ckw0cgxl97zzrh1alxng-qutebrowser-1.4.1/share/qutebrowser/userscripts/rss: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/5fcbgljgivb1ckw0cgxl97zzrh1alxng-qutebrowser-1.4.1/share/qutebrowser/userscripts/tor_identity: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/5fcbgljgivb1ckw0cgxl97zzrh1alxng-qutebrowser-1.4.1/share/qutebrowser/userscripts/cast: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/5fcbgljgivb1ckw0cgxl97zzrh1alxng-qutebrowser-1.4.1/share/qutebrowser/userscripts/openfeeds: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/5fcbgljgivb1ckw0cgxl97zzrh1alxng-qutebrowser-1.4.1/share/qutebrowser/userscripts/view_in_mpv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /tmp/nix-build-qutebrowser-1.4.1.drv-0 in /nix/store/5fcbgljgivb1ckw0cgxl97zzrh1alxng-qutebrowser-1.4.1...
wrapping `/nix/store/5fcbgljgivb1ckw0cgxl97zzrh1alxng-qutebrowser-1.4.1/bin/.qutebrowser-wrapped'...
postPatchMkspecs
```
