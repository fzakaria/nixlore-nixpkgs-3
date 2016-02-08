From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] i3status: 2.9 -> 2.10
Date: Mon, 08 Feb 2016 04:28:03 +0000
Message-ID: <12872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12872
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Details in i3status [2.10 changelog](https://github.com/i3/i3status/blob/master/CHANGELOG)

> • wireless/Linux: switch from libiw to libnl. This allows you to run i3status
>   on kernels which don’t have the wext compatibility module enabled.
> • volume: add PulseAudio support. This significantly reduces battery
>   consumption on systems that use PulseAudio, which is the default on any
>   modern Linux desktop.

Moving `PREFIX` to `makeFlags` sets the right `SYSCONFDIR` value so the default setting file can be found.

cc maintainer @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12872
base-commit: ce99feec689b5c5832db1e344246110605e0e3b0
