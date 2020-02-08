From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-daemon expects a user "pulse", but it does not exist
Date: Sat, 08 Feb 2020 17:34:49 +0000
Message-ID: <79220.c583758799@nixpkgs.nixlore.dev>
In-Reply-To: <79220@nixpkgs.nixlore.dev>
References: <79220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79220#issuecomment-583758799
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this in a PantheonVM output
```
[   15.787494] dbus-daemon[542]: dbus[542]: Unknown username "nm-openconnect" in message bus configuration file
[   15.973481] dbus-daemon[542]: dbus[542]: Unknown username "systemd-timesync" in message bus configuration file
[   15.983368] dbus-daemon[542]: dbus[542]: Unknown username "pulse" in message bus configuration file
[   16.074374] dbus-daemon[542]: dbus[542]: Unknown username "nm-openconnect" in message bus configuration file
```
