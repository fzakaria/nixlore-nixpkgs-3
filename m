From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Date: Mon, 01 Jun 2020 04:35:33 +0000
Message-ID: <65235.c636607853@nixpkgs.nixlore.dev>
In-Reply-To: <65235@nixpkgs.nixlore.dev>
References: <65235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65235#issuecomment-636607853
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>it has had no activity for 180 days.

that does not mean it's solved. i can still reproduce it

```
[davidak@gaming:~]$ io.elementary.code --version

[davidak@gaming:~]$ io.elementary.code --help
GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying

[davidak@gaming:~]$ io.elementary.code --version
[WARNING 06:32:08.334429] [dbind] Couldn't connect to accessibility bus: Failed to connect to socket /tmp/dbus-JTQXBdtPJW: Connection refused
Code 3.4.0
```

 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.14, NixOS, 20.03.1950.48723f48ab9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"home-manager-20.03, nixos-20.03.1950.48723f48ab9, nixos-hardware, nixos-unstable-20.09pre226148.0f5ce2fac0c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
