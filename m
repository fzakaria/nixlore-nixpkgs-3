From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 2.2.128100.0627 -> 2.2.128200.0702
Date: Sat, 07 Jul 2018 12:37:04 +0000
Message-ID: <42922.c403212690@nixpkgs.nixlore.dev>
In-Reply-To: <42922@nixpkgs.nixlore.dev>
References: <42922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42922#issuecomment-403212690
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't start zoom now
```
zoom started.
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
I had same problem in past and fixed it by supplying qt.conf:

https://github.com/tadfisher/nixpkgs/blob/16463d728b81f159e3b5f4eaae241841b227d86f/pkgs/applications/networking/instant-messengers/zoom-us/default.nix#L83-L86

Maybe this is because I use Gnome Shell as desktop?
