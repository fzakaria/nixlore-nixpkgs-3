From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Thu, 26 Nov 2015 15:51:48 +0000
Message-ID: <7701.c159945968@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-159945968
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg pushed thanks.

I'm able to compile the gnome test, except it doesn't start (will look at it):

```
machine# [   10.352169] dbus[488]: [system] Activating via systemd: service name='org.freedeskt
op.PolicyKit1' unit='polkit.service'
machine# [   10.358165] systemd[1]: polkit.service: Service lacks both ExecStart= and ExecStop=
 setting. Refusing.
machine# [   10.359743] dbus[488]: [system] Activation via systemd failed for unit 'polkit.serv
ice': Unit polkit.service failed to load: Invalid argument. See system logs and 'systemctl stat
us polkit.service' for details.
```
