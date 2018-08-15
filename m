From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM: No such interface 'org.freedesktop.DisplayManager.AccountsService'
Date: Wed, 15 Aug 2018 17:15:38 +0000
Message-ID: <45059.c413268296@nixpkgs.nixlore.dev>
In-Reply-To: <45059@nixpkgs.nixlore.dev>
References: <45059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45059#issuecomment-413268296
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% nix-shell -p dbus pkgconfig
[nix-shell:~]$ pkg-config --variable interfaces_dir dbus-1
/etc/dbus-1/interfaces
```
Probably, interfaces files should be linked in `/etc/dbus-1/interfaces`?
