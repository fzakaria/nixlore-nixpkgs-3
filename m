From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM fails to start
Date: Mon, 08 Jun 2015 01:34:18 +0000
Message-ID: <8143.c109821519@nixpkgs.nixlore.dev>
In-Reply-To: <8143@nixpkgs.nixlore.dev>
References: <8143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8143#issuecomment-109821519
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing a different error now. The logs appear to contain no errors, but I still only get a black screen with a white dash.

```
-- Logs begin at Thu 2015-04-30 20:43:53 CEST, end at Mon 2015-06-08 03:28:50 CEST. --
Jun 08 03:28:16 nixmonster systemd[1]: Starting X11 Server...
Jun 08 03:28:16 nixmonster systemd[1]: Started X11 Server.
Jun 08 03:28:16 nixmonster sddm[738]: Initializing...
Jun 08 03:28:16 nixmonster sddm[738]: Starting...
Jun 08 03:28:16 nixmonster sddm[738]: Adding new display 0 on vt 7 ...
Jun 08 03:28:16 nixmonster sddm[738]: Adding cookie to "/var/run/sddm/:0"
Jun 08 03:28:16 nixmonster sddm[738]: Display server starting...
Jun 08 03:28:16 nixmonster sddm[738]: Running: /nix/store/7m6x3gki9c09v2iqcajr7z4fjfkpn55c-xserver-wrapper :0 -auth /va
Jun 08 03:28:17 nixmonster sddm[738]: Signal received: SIGUSR1
Jun 08 03:28:17 nixmonster sddm[738]: Running display setup script  "/nix/store/kfnka3dzbpahsi96q9l2lsdpqqv41y56-sddm-0
Jun 08 03:28:17 nixmonster sddm[738]: Display server started.
Jun 08 03:28:17 nixmonster sddm[738]: Socket server starting...
Jun 08 03:28:17 nixmonster sddm[738]: Socket server started.
Jun 08 03:28:17 nixmonster sddm[738]: Greeter starting...
Jun 08 03:28:17 nixmonster sddm-helper[801]: [PAM] Starting...
Jun 08 03:28:17 nixmonster sddm-helper[801]: [PAM] Authenticating...
Jun 08 03:28:17 nixmonster sddm-helper[801]: [PAM] returning.
Jun 08 03:28:17 nixmonster sddm[738]: Greeter session started successfully
Jun 08 03:28:17 nixmonster sddm[738]: Auth: sddm-helper exited successfully
Jun 08 03:28:17 nixmonster sddm[1367]: Greeter stopped.
```
