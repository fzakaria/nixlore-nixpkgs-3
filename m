From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libimobiledevice software is outdated and without maintainers
Date: Sun, 27 May 2018 04:21:05 +0000
Message-ID: <40952.c392304310@nixpkgs.nixlore.dev>
In-Reply-To: <40952@nixpkgs.nixlore.dev>
References: <40952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40952#issuecomment-392304310
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are links to all libimobliedevice's related nix expressions:
[libimobiledevice](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libimobiledevice/default.nix)
[libplist](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libplist/default.nix)
[usbmuxd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/usbmuxd/default.nix)
[libusbmuxd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libusbmuxd/default.nix)
[ifuse](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/filesystems/ifuse/default.nix)

ifuse is the only exception to being outdated as it's still functional, or appears to be, as of it's latest release in 2014.
