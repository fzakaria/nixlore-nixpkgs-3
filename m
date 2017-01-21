From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xf86-video-intel: release is very old and possibly incompatible with current kernel; consider building from git?
Date: Sat, 21 Jan 2017 14:19:59 +0000
Message-ID: <21953.c274264494@nixpkgs.nixlore.dev>
In-Reply-To: <21953@nixpkgs.nixlore.dev>
References: <21953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21953#issuecomment-274264494
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The modesetting fixes the graphics glitches for my graphics card (Intel HD Graphics 5500). Using vaapi also works out of the box like with the intel driver.

Only downsides for me are that the xrandr outputs are named differently and xbacklight doesn't work. Setting via `/sys/class/backlight/intel_backlight/brightness` still works, though.
