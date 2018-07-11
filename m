From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.4.0 -> 1.4.1
Date: Wed, 11 Jul 2018 16:03:03 +0000
Message-ID: <43365.c404223725@nixpkgs.nixlore.dev>
In-Reply-To: <43365@nixpkgs.nixlore.dev>
References: <43365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43365#issuecomment-404223725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43365&attempt_id=e5aab7c6-fdc6-4759-9039-193b22ddae58)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/yj2fx2zsis6fyvsq2ic664abl8m5lj29-qutebrowser-1.4.1/share/qutebrowser/userscripts/qute-keepass: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/yj2fx2zsis6fyvsq2ic664abl8m5lj29-qutebrowser-1.4.1/share/qutebrowser/userscripts/openfeeds: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/yj2fx2zsis6fyvsq2ic664abl8m5lj29-qutebrowser-1.4.1/share/qutebrowser/scripts/open_url_in_instance.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/yj2fx2zsis6fyvsq2ic664abl8m5lj29-qutebrowser-1.4.1/share/qutebrowser/scripts/importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/yj2fx2zsis6fyvsq2ic664abl8m5lj29-qutebrowser-1.4.1/share/qutebrowser/scripts/dictcli.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/yj2fx2zsis6fyvsq2ic664abl8m5lj29-qutebrowser-1.4.1/share/qutebrowser/scripts/keytester.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/yj2fx2zsis6fyvsq2ic664abl8m5lj29-qutebrowser-1.4.1...
wrapping `/nix/store/yj2fx2zsis6fyvsq2ic664abl8m5lj29-qutebrowser-1.4.1/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/yj2fx2zsis6fyvsq2ic664abl8m5lj29-qutebrowser-1.4.1
```
