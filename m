From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: fix the build with poppler-0.67.0
Date: Wed, 01 Aug 2018 07:54:40 +0000
Message-ID: <44283.c409484781@nixpkgs.nixlore.dev>
In-Reply-To: <44283@nixpkgs.nixlore.dev>
References: <44283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44283#issuecomment-409484781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44283&attempt_id=b78739da-188c-4be5-8221-ebf537eddc20)

Attempted: cups-filters, system-config-printer

Partial log (click to expand)
```
/nix/store/lsmhnj70420bksvnqj5k9hpq21ihljfc-system-config-printer-1.5.11/share/system-config-printer/troubleshoot/__init__.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/bin/python3"
/nix/store/lsmhnj70420bksvnqj5k9hpq21ihljfc-system-config-printer-1.5.11/share/system-config-printer/pysmb.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/bin/python3"
/nix/store/lsmhnj70420bksvnqj5k9hpq21ihljfc-system-config-printer-1.5.11/bin/.install-printerdriver-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/lsmhnj70420bksvnqj5k9hpq21ihljfc-system-config-printer-1.5.11/bin/.system-config-printer-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/lsmhnj70420bksvnqj5k9hpq21ihljfc-system-config-printer-1.5.11/bin/.system-config-printer-applet-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/lsmhnj70420bksvnqj5k9hpq21ihljfc-system-config-printer-1.5.11/bin/.scp-dbus-service-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/lsmhnj70420bksvnqj5k9hpq21ihljfc-system-config-printer-1.5.11/etc/udev/udev-add-printer: interpreter directive changed from "/usr/bin/python3 -sB" to "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/bin/python3 -sB"
checking for references to /build in /nix/store/lsmhnj70420bksvnqj5k9hpq21ihljfc-system-config-printer-1.5.11...
/nix/store/fbl03vnkcdvkq4ad216mq3amvh51lyz6-cups-filters-1.20.4
/nix/store/lsmhnj70420bksvnqj5k9hpq21ihljfc-system-config-printer-1.5.11
```
