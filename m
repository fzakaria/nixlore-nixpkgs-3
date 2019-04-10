From: "lePerdu" <lePerdu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm can't start a GNOME wayland session
Date: Wed, 10 Apr 2019 23:04:35 +0000
Message-ID: <56342.c481899840@nixpkgs.nixlore.dev>
In-Reply-To: <56342@nixpkgs.nixlore.dev>
References: <56342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56342#issuecomment-481899840
X-GitHub-Login: lePerdu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on the `nixos-unstable` channel and can start the GNOME wayland session manually with
```
env XDG_SESSION_TYPE=wayland dbus-run-session /nix/store/...gnome-session-3.28.1/bin/gnome-session
```
