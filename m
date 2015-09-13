From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild switch" (seemingly) kills networking
Date: Sun, 13 Sep 2015 13:46:52 +0000
Message-ID: <9821.c139878173@nixpkgs.nixlore.dev>
In-Reply-To: <9821@nixpkgs.nixlore.dev>
References: <9821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9821#issuecomment-139878173
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar: I'll see what I can find out on monday (when I get access to the machine again). But from memory, I only added "services.docker.enable = true;" and updated the 15.09 channel, before nixos-rebuild. I'm guessing either from 15.09.75.something (or later) and up to 15.09.308.2734724 (or something slightly earlier).

Note that I've had this issue a couple of times before, on the 14.12 branch. Then it was two completely different machines (and different network) than I use now.

Hm, if nobody else has ever seen this, I must be doing something weird/wrong. I hope I figure out something from the system log on monday.
