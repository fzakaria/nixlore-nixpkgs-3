From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3 -> 2.3.1
Date: Tue, 05 Jun 2018 22:10:42 +0000
Message-ID: <41501.c394876837@nixpkgs.nixlore.dev>
In-Reply-To: <41501@nixpkgs.nixlore.dev>
References: <41501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41501#issuecomment-394876837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41501&attempt_id=f91b3442-5337-40ea-95b5-c64e0af3ac14)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/l56gn6d9mhf9w91awvnwp8xyz5n21ihq-xpra-2.3.1/lib/xpra/auth_dialog: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
/nix/store/l56gn6d9mhf9w91awvnwp8xyz5n21ihq-xpra-2.3.1/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/l56gn6d9mhf9w91awvnwp8xyz5n21ihq-xpra-2.3.1/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
/nix/store/l56gn6d9mhf9w91awvnwp8xyz5n21ihq-xpra-2.3.1/lib/cups/backend/xpraforwarder: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
checking for references to /build in /nix/store/l56gn6d9mhf9w91awvnwp8xyz5n21ihq-xpra-2.3.1...
wrapping `/nix/store/l56gn6d9mhf9w91awvnwp8xyz5n21ihq-xpra-2.3.1/bin/xpra_launcher'...
wrapping `/nix/store/l56gn6d9mhf9w91awvnwp8xyz5n21ihq-xpra-2.3.1/bin/.xpra-wrapped'...
wrapping `/nix/store/l56gn6d9mhf9w91awvnwp8xyz5n21ihq-xpra-2.3.1/bin/xpra_signal_listener'...
wrapping `/nix/store/l56gn6d9mhf9w91awvnwp8xyz5n21ihq-xpra-2.3.1/bin/xpra_browser'...
running install tests
```
