From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.3.3 -> 1.4.0
Date: Tue, 03 Jul 2018 15:26:18 +0000
Message-ID: <42916.c402196759@nixpkgs.nixlore.dev>
In-Reply-To: <42916@nixpkgs.nixlore.dev>
References: <42916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42916#issuecomment-402196759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42916&attempt_id=cc0b1a4f-8b9b-49e7-8f51-94128e2f269a)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/2jniambqfbbs9phdk86lchwz5sawda6k-qutebrowser-1.4.0/share/qutebrowser/userscripts/taskadd: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/2jniambqfbbs9phdk86lchwz5sawda6k-qutebrowser-1.4.0/share/qutebrowser/userscripts/tor_identity: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/2jniambqfbbs9phdk86lchwz5sawda6k-qutebrowser-1.4.0/share/qutebrowser/userscripts/view_in_mpv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/2jniambqfbbs9phdk86lchwz5sawda6k-qutebrowser-1.4.0/share/qutebrowser/scripts/importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/2jniambqfbbs9phdk86lchwz5sawda6k-qutebrowser-1.4.0/share/qutebrowser/scripts/dictcli.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/2jniambqfbbs9phdk86lchwz5sawda6k-qutebrowser-1.4.0/share/qutebrowser/scripts/keytester.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/2jniambqfbbs9phdk86lchwz5sawda6k-qutebrowser-1.4.0/share/qutebrowser/scripts/open_url_in_instance.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/2jniambqfbbs9phdk86lchwz5sawda6k-qutebrowser-1.4.0...
wrapping `/nix/store/2jniambqfbbs9phdk86lchwz5sawda6k-qutebrowser-1.4.0/bin/.qutebrowser-wrapped'...
postPatchMkspecs
```
