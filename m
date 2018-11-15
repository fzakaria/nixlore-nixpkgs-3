From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4 and dbus issues
Date: Thu, 15 Nov 2018 04:41:03 +0000
Message-ID: <50355.c438915311@nixpkgs.nixlore.dev>
In-Reply-To: <50355@nixpkgs.nixlore.dev>
References: <50355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50355#issuecomment-438915311
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

more info about commands not working for me 
```
Nov 14 23:34:41 ford pkexec[2670]: mog: Error executing command as another user: Not authorized [USER=root] [TTY=unknown] [CWD=/] [COMMAND=/nix/store/0mjwvqrzrzfdrqnxdcykymqx5gsr2m6g-xfce4-power-manager-1.4.4/sbin/xfpm-power-backlight-helper --set-brightness 1364]
Nov 14 23:30:55 ford xsession[1228]: ERROR:dbus.proxies:Introspect error on :1.2:/: dbus.exceptions.DBusException: org.freedesktop.DBus.Error.AccessDenied: Rejected send message, 3 matched rules; type="method_call", sender=":1.66" (uid=1000 pid=2448 comm="/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python") interface="org.freedesktop.DBus.Introspectable" member="Introspect" error name="(unset)" requested_reply="0" destination=":1.2" (uid=0 pid=885 comm="/nix/store/h6vhiy33wc9gvfbb3zbv0ii3fkij19s0-bluez-")
```
