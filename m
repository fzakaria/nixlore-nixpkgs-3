From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] XBMC RetroArch integration and some cores
Date: Thu, 18 Sep 2014 10:56:01 +0000
Message-ID: <4078.c56023374@nixpkgs.nixlore.dev>
In-Reply-To: <4078@nixpkgs.nixlore.dev>
References: <4078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4078#issuecomment-56023374
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Set up your gamepad(s) with XBMC, don't remember this one, sorry.
2. Add xbmc-retroarch-advanced-launchers to your system packages and configure the cores you want.
3. Install [AdvancedLauncher](http://forum.xbmc.org/showthread.php?tid=85724). Create the system launchers you want. Each will require some fluff a ROM directory and a exec. Use the scripts from above, e.g. xbmc-fceumm, if you enabled nixpkgs.config.retroarch.enableFceumm = true;
4. Add rom(s) to the launcher(s).
5. Use retroarch-joyconfig to map your buttons, add that config to .config/retroarch/retroarch.cfg
6. Play?
