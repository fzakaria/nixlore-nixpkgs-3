From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.3.1 -> 1.3.2
Date: Thu, 14 Jun 2018 05:52:56 +0000
Message-ID: <41965.c397179311@nixpkgs.nixlore.dev>
In-Reply-To: <41965@nixpkgs.nixlore.dev>
References: <41965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41965#issuecomment-397179311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41965&attempt_id=3e4131c8-ab74-487f-bbce-e3423c308260)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/r6y48nsvn85y1dwkic95jl7nkzgkvg2v-qutebrowser-1.3.2/share/qutebrowser/userscripts/format_json: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/r6y48nsvn85y1dwkic95jl7nkzgkvg2v-qutebrowser-1.3.2/share/qutebrowser/userscripts/qute-pass: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/l1xvmpqqb3mchsjnjki18siij7yw2w2s-python3-3.6.5/bin/python3"
/nix/store/r6y48nsvn85y1dwkic95jl7nkzgkvg2v-qutebrowser-1.3.2/share/qutebrowser/userscripts/qute-keepass: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/l1xvmpqqb3mchsjnjki18siij7yw2w2s-python3-3.6.5/bin/python3"
/nix/store/r6y48nsvn85y1dwkic95jl7nkzgkvg2v-qutebrowser-1.3.2/share/qutebrowser/userscripts/password_fill: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/r6y48nsvn85y1dwkic95jl7nkzgkvg2v-qutebrowser-1.3.2/share/qutebrowser/userscripts/taskadd: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/r6y48nsvn85y1dwkic95jl7nkzgkvg2v-qutebrowser-1.3.2/share/qutebrowser/userscripts/readability: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l1xvmpqqb3mchsjnjki18siij7yw2w2s-python3-3.6.5/bin/python"
/nix/store/r6y48nsvn85y1dwkic95jl7nkzgkvg2v-qutebrowser-1.3.2/share/qutebrowser/userscripts/qutedmenu: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
wrapping `/nix/store/r6y48nsvn85y1dwkic95jl7nkzgkvg2v-qutebrowser-1.3.2/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/r6y48nsvn85y1dwkic95jl7nkzgkvg2v-qutebrowser-1.3.2
```
