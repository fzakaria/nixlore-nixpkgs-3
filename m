From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] qutebrowser: fix CVE-2018-10895
Date: Wed, 11 Jul 2018 16:54:37 +0000
Message-ID: <43368.c404239305@nixpkgs.nixlore.dev>
In-Reply-To: <43368@nixpkgs.nixlore.dev>
References: <43368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43368#issuecomment-404239305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43368&attempt_id=34543686-e827-4397-bd38-ed04a4feae50)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/r0xzyyhdzg5lqwipn18zgz8i91kkrjx6-qutebrowser-1.3.3/share/qutebrowser/userscripts/openfeeds: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/9h2466piwdv00fz9phg3an7p0bf2bkr7-python3-3.6.5/bin/python3"
/nix/store/r0xzyyhdzg5lqwipn18zgz8i91kkrjx6-qutebrowser-1.3.3/share/qutebrowser/userscripts/open_download: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/1gk1g42x90yp3avlz3grxv917ppvqf5s-bash-4.4-p12/bin/bash"
/nix/store/r0xzyyhdzg5lqwipn18zgz8i91kkrjx6-qutebrowser-1.3.3/share/qutebrowser/userscripts/getbib: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/9h2466piwdv00fz9phg3an7p0bf2bkr7-python3-3.6.5/bin/python3"
/nix/store/r0xzyyhdzg5lqwipn18zgz8i91kkrjx6-qutebrowser-1.3.3/share/qutebrowser/userscripts/format_json: interpreter directive changed from "/bin/sh" to "/nix/store/1gk1g42x90yp3avlz3grxv917ppvqf5s-bash-4.4-p12/bin/sh"
/nix/store/r0xzyyhdzg5lqwipn18zgz8i91kkrjx6-qutebrowser-1.3.3/share/qutebrowser/userscripts/dmenu_qutebrowser: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/1gk1g42x90yp3avlz3grxv917ppvqf5s-bash-4.4-p12/bin/bash"
/nix/store/r0xzyyhdzg5lqwipn18zgz8i91kkrjx6-qutebrowser-1.3.3/share/qutebrowser/userscripts/cast: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/1gk1g42x90yp3avlz3grxv917ppvqf5s-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/r0xzyyhdzg5lqwipn18zgz8i91kkrjx6-qutebrowser-1.3.3...
wrapping `/nix/store/r0xzyyhdzg5lqwipn18zgz8i91kkrjx6-qutebrowser-1.3.3/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/r0xzyyhdzg5lqwipn18zgz8i91kkrjx6-qutebrowser-1.3.3
```
