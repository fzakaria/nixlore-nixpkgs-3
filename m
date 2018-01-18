From: "ookhoi" <ookhoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Nvidia Prime
Date: Thu, 18 Jan 2018 07:25:52 +0000
Message-ID: <33624.c358560583@nixpkgs.nixlore.dev>
In-Reply-To: <33624@nixpkgs.nixlore.dev>
References: <33624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33624#issuecomment-358560583
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doh you are right, I've included `services.xserver.enable = true;` and `services.xserver.autorun = false;` now.

And `session = "none+i3";` + `services.xserver.windowManager.i3.enable =  true;`.

There is no way to test Xwayland without the last two?
