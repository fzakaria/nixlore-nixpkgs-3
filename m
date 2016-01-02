From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot add printer with GNOME GUI (grayed out)
Date: Sat, 02 Jan 2016 16:21:08 +0000
Message-ID: <12058.c168403566@nixpkgs.nixlore.dev>
In-Reply-To: <12058@nixpkgs.nixlore.dev>
References: <12058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12058#issuecomment-168403566
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: Spot on!

```
$ cat /nix/store/8p4w7v88winr0zlgqd08qnc4hh8picia-system-config-printer-1.3.12/share/dbus-1/services/org.fedoraproject.Config.Printing.service
[D-BUS Service]
Name=org.fedoraproject.Config.Printing
Exec=/usr/bin/scp-dbus-service
```
