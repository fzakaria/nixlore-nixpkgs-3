From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clean up branches
Date: Mon, 12 Mar 2018 12:23:07 +0000
Message-ID: <36755.c372291713@nixpkgs.nixlore.dev>
In-Reply-To: <36755@nixpkgs.nixlore.dev>
References: <36755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36755#issuecomment-372291713
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree that we actually do lose history forever, as everyone who cloned before the deletion has it and can restore it at any point. What's the point of dvcs if not this? I also disagree that all history is worth keeping track of, *especially* on a shared mainline development tree. Would you propose we add branch protection to *all* branches so we can never force-push either?

There is a meaningful distinction between "this is a permanent reference with reliable history" and "this is a shared community effort that may or may not go anywhere and may be changed at any time". Git branches on the mainline tree are a perfectly reasonable way to express both, provided we layer a policy on top (e.g. branch protection, a list of reliable branches, etc.).
