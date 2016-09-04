From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Sun, 04 Sep 2016 15:52:53 +0000
Message-ID: <16514.c244611078@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-244611078
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same switching from freshly booted 16.03 and upgrading to 16.09:

```
Sep 04 17:50:26 guava dbus[921]: [system] Unable to reload configuration: Failed to open "/etc/dbus-1/system.con
Sep 04 17:50:26 guava dbus-send[13285]: Error org.freedesktop.DBus.Error.FileNotFound: Failed to open "/etc/dbus
```

Pretty sure we'll get more reports like this once 16.09 channels are available.
