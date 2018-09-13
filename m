From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: port to gtk3
Date: Thu, 13 Sep 2018 16:45:44 +0000
Message-ID: <46613.c421074007@nixpkgs.nixlore.dev>
In-Reply-To: <46613@nixpkgs.nixlore.dev>
References: <46613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46613#issuecomment-421074007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46613&attempt_id=d2087e2c-de8b-484a-8bb5-876a16b519b6)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/46mys3w4shwq4qak68hm1xajgvan5f0s-xpra-2.3.3/lib/xpra/gvfs-open: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/46mys3w4shwq4qak68hm1xajgvan5f0s-xpra-2.3.3/lib/xpra/auth_dialog: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python"
/nix/store/46mys3w4shwq4qak68hm1xajgvan5f0s-xpra-2.3.3/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/46mys3w4shwq4qak68hm1xajgvan5f0s-xpra-2.3.3/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python"
/nix/store/46mys3w4shwq4qak68hm1xajgvan5f0s-xpra-2.3.3/lib/cups/backend/xpraforwarder: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/46mys3w4shwq4qak68hm1xajgvan5f0s-xpra-2.3.3...
wrapping `/nix/store/46mys3w4shwq4qak68hm1xajgvan5f0s-xpra-2.3.3/bin/.xpra_browser-wrapped'...
wrapping `/nix/store/46mys3w4shwq4qak68hm1xajgvan5f0s-xpra-2.3.3/bin/.xpra_launcher-wrapped'...
wrapping `/nix/store/46mys3w4shwq4qak68hm1xajgvan5f0s-xpra-2.3.3/bin/.xpra-wrapped'...
wrapping `/nix/store/46mys3w4shwq4qak68hm1xajgvan5f0s-xpra-2.3.3/bin/.xpra_signal_listener-wrapped'...
```
