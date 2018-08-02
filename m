From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-systemd: init at 0.1.0
Date: Thu, 02 Aug 2018 02:51:16 +0000
Message-ID: <43550.c409788918@nixpkgs.nixlore.dev>
In-Reply-To: <43550@nixpkgs.nixlore.dev>
References: <43550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43550#issuecomment-409788918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43550&attempt_id=4525a4a8-e0de-40b1-bcde-cf1d58e7ab9a)

Attempted: rofi-systemd

Partial log (click to expand)
```
unpacking source archive /nix/store/kvnazkywglcd45xcy617arvzzm17yn1c-source
source root is source
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
patching script interpreter paths in /nix/store/x45sb2c37ibg17mlgylfy5iv4l200hjh-rofi-systemd-0.1.0/bin
/nix/store/x45sb2c37ibg17mlgylfy5iv4l200hjh-rofi-systemd-0.1.0/bin/rofi-systemd: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/x45sb2c37ibg17mlgylfy5iv4l200hjh-rofi-systemd-0.1.0
```
