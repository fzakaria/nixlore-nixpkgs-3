From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBus and Xfce
Date: Wed, 01 Feb 2017 12:28:54 +0000
Message-ID: <22302.c276645713@nixpkgs.nixlore.dev>
In-Reply-To: <22302@nixpkgs.nixlore.dev>
References: <22302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22302#issuecomment-276645713
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this, for me `strace` shows:

```
[pid 12068] open("/run/current-system/sw/share/dbus-1/session.conf", O_RDONLY) = 4
[pid 12068] open("/etc/dbus-1/session.conf", O_RDONLY) = 4
```
