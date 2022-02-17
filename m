From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting profile picture in gnome-control-center no longer works
Date: Thu, 17 Feb 2022 14:45:50 +0000
Message-ID: <85357.c1043025605@nixpkgs.nixlore.dev>
In-Reply-To: <85357@nixpkgs.nixlore.dev>
References: <85357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85357#issuecomment-1043025605
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I tried the solution by @OCharnyshevich but I'm getting this:

```
$ sudo systemctl edit accounts-daemon.service
Failed to open "/etc/systemd/system/accounts-daemon.service.d/.#override.confb27f1af2eb35a46f": Read-only file system
```

I guess I need to make the change through `/etc/nixos/configuration.nix`, but I don't know how. Would anyone guide me please?
