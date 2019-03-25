From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] evince: enable all features
Date: Mon, 25 Mar 2019 16:03:39 +0000
Message-ID: <58259.c476264360@nixpkgs.nixlore.dev>
In-Reply-To: <58259@nixpkgs.nixlore.dev>
References: <58259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58259#issuecomment-476264360
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The postscript fix needs to be backported to the release branch as well.
> Does that mean you want this change for 19.03 directly?
> You should probably make this pr against 19.03 then, as my comment above won't be a problem.

Postscript support used to work in 18.09; so I'd like to see this regression fixed soon and also for the 19.03 release.

I could make one PR just for the postscript fix for master/19.03, and then make the other changes against the 3.32 branch (including meson migration if you want).  @worldofpeace Does that work for you?
