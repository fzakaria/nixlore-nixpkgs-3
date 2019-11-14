From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: make desktopManager.default work
Date: Thu, 14 Nov 2019 20:45:17 +0000
Message-ID: <73378.c554071739@nixpkgs.nixlore.dev>
In-Reply-To: <73378@nixpkgs.nixlore.dev>
References: <73378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73378#issuecomment-554071739
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure this will work right with desktopManager + windowManager

I think it should work, every dm+wm combo gets it's own `.desktop` file named `${dm}+${wm}.desktop`, so I can't see any real reason why it wouldn't work?
