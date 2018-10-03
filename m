From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3.3 -> 2.3.4
Date: Wed, 03 Oct 2018 07:19:59 +0000
Message-ID: <47705.c426536290@nixpkgs.nixlore.dev>
In-Reply-To: <47705@nixpkgs.nixlore.dev>
References: <47705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47705#issuecomment-426536290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47705&attempt_id=1282ec56-13d3-43a6-a806-5d89931103e3)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/jvsinv1qjb6cqfpb2ld928c5rxgfmiaf-xpra-2.3.4/lib/xpra/auth_dialog: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hwvbbmqyshry7q5r6qb612i12z8pgva9-python-2.7.15/bin/python"
/nix/store/jvsinv1qjb6cqfpb2ld928c5rxgfmiaf-xpra-2.3.4/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/jvsinv1qjb6cqfpb2ld928c5rxgfmiaf-xpra-2.3.4/lib/xpra/gvfs-open: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/jvsinv1qjb6cqfpb2ld928c5rxgfmiaf-xpra-2.3.4/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hwvbbmqyshry7q5r6qb612i12z8pgva9-python-2.7.15/bin/python"
checking for references to /build in /nix/store/jvsinv1qjb6cqfpb2ld928c5rxgfmiaf-xpra-2.3.4...
wrapping `/nix/store/jvsinv1qjb6cqfpb2ld928c5rxgfmiaf-xpra-2.3.4/bin/.xpra-wrapped'...
wrapping `/nix/store/jvsinv1qjb6cqfpb2ld928c5rxgfmiaf-xpra-2.3.4/bin/xpra_browser'...
wrapping `/nix/store/jvsinv1qjb6cqfpb2ld928c5rxgfmiaf-xpra-2.3.4/bin/xpra_launcher'...
wrapping `/nix/store/jvsinv1qjb6cqfpb2ld928c5rxgfmiaf-xpra-2.3.4/bin/xpra_signal_listener'...
running install tests
```
