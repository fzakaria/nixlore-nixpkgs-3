From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-systemd: init at 0.1.0
Date: Thu, 02 Aug 2018 02:51:50 +0000
Message-ID: <43550.c409789018@nixpkgs.nixlore.dev>
In-Reply-To: <43550@nixpkgs.nixlore.dev>
References: <43550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43550#issuecomment-409789018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43550&attempt_id=1d3f9b02-a74f-4e16-9285-74564f24a66d)

Attempted: rofi-systemd

Partial log (click to expand)
```
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
installing
post-installation fixup
patching script interpreter paths in /nix/store/ww2q305x49p2gjgla52hjyfmn123mwzl-rofi-systemd-0.1.0/bin
/nix/store/ww2q305x49p2gjgla52hjyfmn123mwzl-rofi-systemd-0.1.0/bin/rofi-systemd: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/ww2q305x49p2gjgla52hjyfmn123mwzl-rofi-systemd-0.1.0
```
