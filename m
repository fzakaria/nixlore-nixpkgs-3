From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3.3 -> 2.3.4
Date: Wed, 03 Oct 2018 07:18:32 +0000
Message-ID: <47705.c426535969@nixpkgs.nixlore.dev>
In-Reply-To: <47705@nixpkgs.nixlore.dev>
References: <47705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47705#issuecomment-426535969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47705&attempt_id=e586355e-ab27-4eac-b259-708d91bb476d)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/4vmgmzdim7l4qnbqppz54mp14sn5l4jp-xpra-2.3.4/lib/xpra/auth_dialog: interpreter directive changed from "/usr/bin/env python" to "/nix/store/25z9ppmwr6pjy039lkfywabg422clgn6-python-2.7.15/bin/python"
/nix/store/4vmgmzdim7l4qnbqppz54mp14sn5l4jp-xpra-2.3.4/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/4vmgmzdim7l4qnbqppz54mp14sn5l4jp-xpra-2.3.4/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/25z9ppmwr6pjy039lkfywabg422clgn6-python-2.7.15/bin/python"
/nix/store/4vmgmzdim7l4qnbqppz54mp14sn5l4jp-xpra-2.3.4/lib/cups/backend/xpraforwarder: interpreter directive changed from "/usr/bin/env python" to "/nix/store/25z9ppmwr6pjy039lkfywabg422clgn6-python-2.7.15/bin/python"
checking for references to /build in /nix/store/4vmgmzdim7l4qnbqppz54mp14sn5l4jp-xpra-2.3.4...
wrapping `/nix/store/4vmgmzdim7l4qnbqppz54mp14sn5l4jp-xpra-2.3.4/bin/xpra_launcher'...
wrapping `/nix/store/4vmgmzdim7l4qnbqppz54mp14sn5l4jp-xpra-2.3.4/bin/.xpra-wrapped'...
wrapping `/nix/store/4vmgmzdim7l4qnbqppz54mp14sn5l4jp-xpra-2.3.4/bin/xpra_signal_listener'...
wrapping `/nix/store/4vmgmzdim7l4qnbqppz54mp14sn5l4jp-xpra-2.3.4/bin/xpra_browser'...
running install tests
```
