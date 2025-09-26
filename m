From: "fkeglevich" <fkeglevich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haxe + OpenFl Could not initialize SDL: No available video device.
Date: Fri, 26 Sep 2025 17:43:05 +0000
Message-ID: <40964.c3339825798@nixpkgs.nixlore.dev>
In-Reply-To: <40964@nixpkgs.nixlore.dev>
References: <40964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40964#issuecomment-3339825798
X-GitHub-Login: fkeglevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what are the wayland equivalent's for these packages

Hmmmm, I'm not entirely sure if OpenFL can work directly on Wayland. I didn't tested that.

In my machine I'm currently running Wayland, but I also have X11 enabled with:

`services.xserver.enable = true;`

But well, I'm able to run and compile OpenFL apps... I think I'll try removing the X11 libs and see what happens...
