From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Wed, 21 Mar 2018 07:06:07 +0000
Message-ID: <37316.c374848977@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-374848977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=0b7f9118-0689-4b2b-9643-333199dd766e)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/xgirxj0vfmysl4835xjwkki81wmj2ybq-qutebrowser-1.2.0/share/qutebrowser/userscripts/view_in_mpv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/xgirxj0vfmysl4835xjwkki81wmj2ybq-qutebrowser-1.2.0/share/qutebrowser/userscripts/cast: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/xgirxj0vfmysl4835xjwkki81wmj2ybq-qutebrowser-1.2.0/share/qutebrowser/userscripts/readability: interpreter directive changed from "/usr/bin/env python" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python"
/nix/store/xgirxj0vfmysl4835xjwkki81wmj2ybq-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python3"
/nix/store/xgirxj0vfmysl4835xjwkki81wmj2ybq-qutebrowser-1.2.0/share/qutebrowser/scripts/keytester.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python3"
/nix/store/xgirxj0vfmysl4835xjwkki81wmj2ybq-qutebrowser-1.2.0/share/qutebrowser/scripts/open_url_in_instance.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/xgirxj0vfmysl4835xjwkki81wmj2ybq-qutebrowser-1.2.0/share/qutebrowser/scripts/importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python3"
checking for references to /tmp/nix-build-qutebrowser-1.2.0.drv-0 in /nix/store/xgirxj0vfmysl4835xjwkki81wmj2ybq-qutebrowser-1.2.0...
wrapping `/nix/store/xgirxj0vfmysl4835xjwkki81wmj2ybq-qutebrowser-1.2.0/bin/.qutebrowser-wrapped'...
postPatchMkspecs
```
