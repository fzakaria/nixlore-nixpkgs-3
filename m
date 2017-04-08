From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Sat, 08 Apr 2017 19:09:06 +0000
Message-ID: <24563.c292739079@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-292739079
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also have nix store paths in ~/.config/ksmserverrc. Haven't confirmed that removing them works around the problem yet, but seems very likely.
> 
> Would an approach like I took in #20806 help here?

You mean pointing Plasma to a symlink? I doubt it would help because we already have to patch Plasma to resolve symlinks. I fear the resolved path would still be saved in your configuration files.
