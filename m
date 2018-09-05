From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.4.1 -> 1.4.2
Date: Wed, 05 Sep 2018 14:28:47 +0000
Message-ID: <46096.c418751664@nixpkgs.nixlore.dev>
In-Reply-To: <46096@nixpkgs.nixlore.dev>
References: <46096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46096#issuecomment-418751664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46096&attempt_id=321b7202-0725-4f34-b496-e70960a129a2)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/1hxrlgwq8c4c2r8m5h8aslv1fx4nmx7f-qutebrowser-1.4.2/share/qutebrowser/userscripts/openfeeds: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
/nix/store/1hxrlgwq8c4c2r8m5h8aslv1fx4nmx7f-qutebrowser-1.4.2/share/qutebrowser/userscripts/open_download: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/1hxrlgwq8c4c2r8m5h8aslv1fx4nmx7f-qutebrowser-1.4.2/share/qutebrowser/userscripts/getbib: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
/nix/store/1hxrlgwq8c4c2r8m5h8aslv1fx4nmx7f-qutebrowser-1.4.2/share/qutebrowser/userscripts/format_json: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/1hxrlgwq8c4c2r8m5h8aslv1fx4nmx7f-qutebrowser-1.4.2/share/qutebrowser/userscripts/dmenu_qutebrowser: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/1hxrlgwq8c4c2r8m5h8aslv1fx4nmx7f-qutebrowser-1.4.2/share/qutebrowser/userscripts/cast: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/1hxrlgwq8c4c2r8m5h8aslv1fx4nmx7f-qutebrowser-1.4.2...
wrapping `/nix/store/1hxrlgwq8c4c2r8m5h8aslv1fx4nmx7f-qutebrowser-1.4.2/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/1hxrlgwq8c4c2r8m5h8aslv1fx4nmx7f-qutebrowser-1.4.2
```
