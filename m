From: "Panky55" <Panky55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haxe + OpenFl Could not initialize SDL: No available video device.
Date: Sat, 27 Sep 2025 09:55:54 +0000
Message-ID: <40964.c3341460882@nixpkgs.nixlore.dev>
In-Reply-To: <40964@nixpkgs.nixlore.dev>
References: <40964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40964#issuecomment-3341460882
X-GitHub-Login: Panky55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > what are the wayland equivalent's for these packages
> 
> Hmmmm, I'm not entirely sure if OpenFL can work directly on Wayland. I didn't tested that.
> 
> In my machine I'm currently running Wayland, but I also have X11 enabled with:
> 
> `services.xserver.enable = true;`
> 
> But well, I'm able to run and compile OpenFL apps... I think I'll try removing the X11 libs and see what happens...

ive been able to run games that use openfl with haxeflixel with wayland on other distros just fine
