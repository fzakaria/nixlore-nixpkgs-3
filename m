From: "thinkpad20" <thinkpad20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Liblapack atlas dependency optional
Date: Fri, 29 May 2015 02:47:23 +0000
Message-ID: <8042.c106663972@nixpkgs.nixlore.dev>
In-Reply-To: <8042@nixpkgs.nixlore.dev>
References: <8042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8042#issuecomment-106663972
X-GitHub-Login: thinkpad20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I think it's a bit unfortunate that you're not addressing my arguments in favor of consolidation: I'm not trying to pick a fight; I just struggle to think of what advantage there is in maintaining two identical files over having one. I'd be happy to hear what those advantages are. But at the end of the day the silly thing is that a piece of beneficial functionality would be held hostage over a point such as this. So I've restored the original configuration, albeit with the cmake modification that my earlier pull request had and other functionality changes I described.
