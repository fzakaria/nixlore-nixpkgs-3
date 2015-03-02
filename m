From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng: 'amazonkaEnv' is broken
Date: Mon, 02 Mar 2015 12:24:04 +0000
Message-ID: <6584.c76703114@nixpkgs.nixlore.dev>
In-Reply-To: <6584@nixpkgs.nixlore.dev>
References: <6584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6584#issuecomment-76703114
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've only ever tested that they build individually, haven't yet used them in envs. It may be that for deep overrides like this the best thing to do is to define a whole new haskell package set. @peti Do you have any ideas for how we might easily create new sets with "chaining", so I can say "take the default haskell package set (including any overrides etc), add these overrides for core and other packages, and that's your amazonka set"?
