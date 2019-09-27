From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: xfce4-screensaver: init at 0.1.8
Date: Fri, 27 Sep 2019 22:47:53 +0000
Message-ID: <69705.c536119313@nixpkgs.nixlore.dev>
In-Reply-To: <69705@nixpkgs.nixlore.dev>
References: <69705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69705#issuecomment-536119313
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems they allow multiple screenlockers
* https://github.com/xfce-mirror/xfce4-session/blob/fd46109d056237410cad6901272c86f6d55a293c/scripts/xflock4#L30

And xfce4-screensaver can function as a locker as well
* https://docs.xfce.org/apps/screensaver/start

So I think it doesn't exactly have to be default enabled if power management is.
Can we make it a separate module?
