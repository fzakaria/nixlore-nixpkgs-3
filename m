From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.1.1 -> 1.1.2
Date: Fri, 09 Mar 2018 18:15:00 +0000
Message-ID: <36679.c371898759@nixpkgs.nixlore.dev>
In-Reply-To: <36679@nixpkgs.nixlore.dev>
References: <36679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36679#issuecomment-371898759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36679&attempt_id=93a061d1-a04b-47b7-b01e-1236303dbdf0)

Partial log (click to expand)
```
/nix/store/9lwwpx668z1jc7f33h2xp6ldg6j8wpv5-qutebrowser-1.1.2/share/qutebrowser/userscripts/view_in_mpv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9lwwpx668z1jc7f33h2xp6ldg6j8wpv5-qutebrowser-1.1.2/share/qutebrowser/userscripts/cast: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9lwwpx668z1jc7f33h2xp6ldg6j8wpv5-qutebrowser-1.1.2/share/qutebrowser/userscripts/readability: interpreter directive changed from "/usr/bin/env python" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python"
/nix/store/9lwwpx668z1jc7f33h2xp6ldg6j8wpv5-qutebrowser-1.1.2/share/qutebrowser/scripts/dictcli.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
/nix/store/9lwwpx668z1jc7f33h2xp6ldg6j8wpv5-qutebrowser-1.1.2/share/qutebrowser/scripts/keytester.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
/nix/store/9lwwpx668z1jc7f33h2xp6ldg6j8wpv5-qutebrowser-1.1.2/share/qutebrowser/scripts/open_url_in_instance.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9lwwpx668z1jc7f33h2xp6ldg6j8wpv5-qutebrowser-1.1.2/share/qutebrowser/scripts/importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
checking for references to /tmp/nix-build-qutebrowser-1.1.2.drv-0 in /nix/store/9lwwpx668z1jc7f33h2xp6ldg6j8wpv5-qutebrowser-1.1.2...
wrapping `/nix/store/9lwwpx668z1jc7f33h2xp6ldg6j8wpv5-qutebrowser-1.1.2/bin/.qutebrowser-wrapped'...
postPatchMkspecs
```
