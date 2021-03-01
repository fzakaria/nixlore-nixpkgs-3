From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-udev-settle.service is overused
Date: Mon, 01 Mar 2021 23:13:26 +0000
Message-ID: <73095.c788382096@nixpkgs.nixlore.dev>
In-Reply-To: <73095@nixpkgs.nixlore.dev>
References: <73095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-788382096
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the message pasted to the module should've noted that the error came from **gnome-shell**, if that's relevant
```
Mar 01 23:09:57 nixos .gnome-shell-wr[914]: Failed to open gpu '/dev/dri/card0': GDBus.Error:org.freedesktop.DBus.Error.AccessDenied: Operation not permitted
Mar 01 23:09:57 nixos .gnome-shell-wr[914]: Failed to create backend: No GPUs found
```

So that patch didn't seem to help.
