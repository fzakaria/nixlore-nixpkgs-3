From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome3: add sound-theme-freedesktop
Date: Wed, 13 Nov 2019 21:38:50 +0000
Message-ID: <71416.c553615762@nixpkgs.nixlore.dev>
In-Reply-To: <71416@nixpkgs.nixlore.dev>
References: <71416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71416#issuecomment-553615762
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My terminal bell suddenly made a sound due to this change, which was a bit annoying to track down (I don't even directly use gnome). Not saying that there's anything wrong with it, since I've apparently been relying on a bug (https://xkcd.com/1172/). Now I just need to figure out how to disable the sounds properly.

I'm not sure the backport is a good idea though. Its a functional change, and maybe not just strictly a fix. Maybe its the right thing to do anyways, I don't know.
