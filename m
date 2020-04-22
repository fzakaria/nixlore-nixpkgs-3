From: "pedrovelho" <pedrovelho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild causes sudo to be required to adjust screen brightness
Date: Wed, 22 Apr 2020 12:23:13 +0000
Message-ID: <14168.c617746483@nixpkgs.nixlore.dev>
In-Reply-To: <14168@nixpkgs.nixlore.dev>
References: <14168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-617746483
X-GitHub-Login: pedrovelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found some stuff into journactl

```sh
Apr 22 14:17:52 fox .gsd-power-wrap[1821]: Error executing backlight helper: Child process stopped by signal 0
Apr 22 14:17:52 fox pkexec[14137]: myusername: The value for the SHELL variable was not found the /etc/shells file [USER=root] [TTY=unknown] [CWD=/home/myusername] [COMMAND=/run/current-system/sw/bin/gnome-settings-daemon/gsd-backlight-helper /sys/devices/pci0000:00/0000:00:02.0/drm/card0/card0-eDP-1/intel_backlight 713]
```
