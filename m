From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Tue, 10 Apr 2018 20:02:50 +0000
Message-ID: <38639.c380228733@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-380228733
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to admit some serious fatigue with this issue. I think this change moves us in the right direction to reasonable semantics for the meta fields and lets us separate the question of what platforms make sense for a package (which belongs with that package) and which packages needn't depend on that package (which belongs downstream). But mostly I just want to be done with this back and forth. So if someone wants to take this on, great, if someone wants to revert enableIfAvailable, fine, just let me know what you decide at the end of the day.
