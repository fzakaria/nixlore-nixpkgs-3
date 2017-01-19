From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xf86-video-intel: release is very old and possibly incompatible with current kernel; consider building from git?
Date: Thu, 19 Jan 2017 09:50:35 +0000
Message-ID: <21953.c273728004@nixpkgs.nixlore.dev>
In-Reply-To: <21953@nixpkgs.nixlore.dev>
References: <21953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21953#issuecomment-273728004
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved to modesetting yesterday and it seems to have solved my long-standing issue with black screen and kernel panic (presumably -- SysRq doesn't work and I don't see the screen) on resume from suspend :D 

EDIT: And now I have [tearing](https://www.youtube.com/watch?v=5xkNy9gfKOg). Oh well...
