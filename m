From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport gitea: 1.6.3 -> 1.6.4
Date: Mon, 21 Jan 2019 18:06:08 +0000
Message-ID: <54364.c456158156@nixpkgs.nixlore.dev>
In-Reply-To: <54364@nixpkgs.nixlore.dev>
References: <54364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54364#issuecomment-456158156
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace Hey,
> 
> I've just built gitea on my raspberry pi. Not sure why it doesn't build on the builder bot.
> 
> ```
> user@rpi-ha ~/nixpkgs $ ./result-bin/bin/gitea 
> 2019/01/21 13:34:38 [W] Custom config '/home/user/nixpkgs/result-bin/bin/custom/conf/app.ini' not found, ignore this if you're running first time
> 2019/01/21 13:34:38 [...s/setting/setting.go:979 NewContext()] [E] Failed to create '/home/user/nixpkgs/result-bin/bin/custom/conf/app.ini': mkdir /home/user/nixpkgs/result-bin/bin/custom: read-only file system
> 
> user@rpi-ha ~/nixpkgs $ ./result-bin/bin/gitea --version
> Gitea version 1.6.4 built with: sqlite
> ```
> 
> And I'd say that the behavior of running the binary is expected since it's not expected to run like that without any config or so. Just wanted to test that the binary works.

That's really great of you to check this :1st_place_medal: 
I'd say in that case, we can merge. No need to hold this off.
