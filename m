From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Date: Sat, 28 Nov 2020 23:55:03 +0000
Message-ID: <65235.c735306810@nixpkgs.nixlore.dev>
In-Reply-To: <65235@nixpkgs.nixlore.dev>
References: <65235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65235#issuecomment-735306810
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this exact error, so it might be fixed.

I created another issue for this new error: https://github.com/NixOS/nixpkgs/issues/105299

```
[davidak@gaming:~]$ io.elementary.code --help
[WARNING 00:54:22.856048] [dbind] Couldn't connect to accessibility bus: Failed to connect to socket /tmp/dbus-qPxE1QbwSH: Connection refused
Usage:
  io.elementary.code [OPTION…] File

Help Options:
  -h, --help               Show help options
  --help-all               Show all help options
  --help-gtk               Show GTK+ Options

Application Options:
  -t, --new-tab            New Tab
  -n, --new-window         New Window
  -v, --version            Print version info and exit
  -s, --set=plugin         Set of plugins
  --display=DISPLAY        X display to use
```

---

 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.18, NixOS, 20.09.1721.896270d629e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"home-manager-20.09, nixos-20.09.1721.896270d629e, nixos-hardware, nixos-unstable-21.03pre251123.b839d4a8557"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
