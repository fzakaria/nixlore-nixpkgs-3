From: "rudolph9" <rudolph9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-daemon expects a user "pulse", but it does not exist
Date: Thu, 03 Sep 2020 17:00:31 +0000
Message-ID: <79220.c686626020@nixpkgs.nixlore.dev>
In-Reply-To: <79220@nixpkgs.nixlore.dev>
References: <79220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79220#issuecomment-686626020
X-GitHub-Login: rudolph9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this issue in 20.03 

```
Sep 03 09:55:49 dbus-daemon[922]: Unknown username "pulse" in message bus configuration file
Sep 03 09:55:49 dbus-daemon[922]: [system] Reloaded configuration
Sep 03 09:55:49 dbus-send[26094]: method return time=1599152149.847327 sender=org.freedesktop.DBus -> destination=:1.670 serial=3 reply_serial=2
Sep 03 09:55:49 systemd[1]: Reloaded D-Bus System Message Bus.
Sep 03 09:55:49 dbus-daemon[922]: Unknown username "pulse" in message bus configuration file
```
