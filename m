From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS: regular problems again (unknown/captive APs)
Date: Wed, 26 Jun 2019 22:07:54 +0000
Message-ID: <63754.c506063090@nixpkgs.nixlore.dev>
In-Reply-To: <63754@nixpkgs.nixlore.dev>
References: <63754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63754#issuecomment-506063090
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(fwiw, I had certainly run that command (`resolvectl flush-caches`) when I had systemd-resolved and it was not fixing the problem. I very strongly suspect that edns is the culprit.)

I've started to wonder if Firefox has some sort of buggy behavior too. I didn't mention it earlier, but I do have times that I can not resolve ANY (aka, new, not negatively-cached misses) hostnames from an already-running Firefox, but if I open Chrome or restart Firefox, things will work normally. It's one of those symptoms that sound so illogical that I would normally suspect user-error or a bad memory, but it's a fairly regular occurence for me as well. Sometimes this even happens on my personal cell phone tether that normally "just works".
