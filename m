From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: port to gtk3
Date: Thu, 13 Sep 2018 16:53:36 +0000
Message-ID: <46613.c421076433@nixpkgs.nixlore.dev>
In-Reply-To: <46613@nixpkgs.nixlore.dev>
References: <46613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46613#issuecomment-421076433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46613&attempt_id=5ae8a38c-9f32-4fd2-b614-727a7e547e0b)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/618lmcmw8n752gg6ypm5ixr5gakzbkcm-xpra-2.3.3/lib/xpra/auth_dialog: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python"
/nix/store/618lmcmw8n752gg6ypm5ixr5gakzbkcm-xpra-2.3.3/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/618lmcmw8n752gg6ypm5ixr5gakzbkcm-xpra-2.3.3/lib/xpra/gvfs-open: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/618lmcmw8n752gg6ypm5ixr5gakzbkcm-xpra-2.3.3/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/618lmcmw8n752gg6ypm5ixr5gakzbkcm-xpra-2.3.3...
wrapping `/nix/store/618lmcmw8n752gg6ypm5ixr5gakzbkcm-xpra-2.3.3/bin/.xpra_signal_listener-wrapped'...
wrapping `/nix/store/618lmcmw8n752gg6ypm5ixr5gakzbkcm-xpra-2.3.3/bin/.xpra_launcher-wrapped'...
wrapping `/nix/store/618lmcmw8n752gg6ypm5ixr5gakzbkcm-xpra-2.3.3/bin/.xpra_browser-wrapped'...
wrapping `/nix/store/618lmcmw8n752gg6ypm5ixr5gakzbkcm-xpra-2.3.3/bin/.xpra-wrapped'...
/nix/store/618lmcmw8n752gg6ypm5ixr5gakzbkcm-xpra-2.3.3
```
