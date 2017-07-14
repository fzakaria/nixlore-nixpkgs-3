From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stable upstream branch?
Date: Fri, 14 Jul 2017 14:20:38 +0000
Message-ID: <27385.c315371745@nixpkgs.nixlore.dev>
In-Reply-To: <27385@nixpkgs.nixlore.dev>
References: <27385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27385#issuecomment-315371745
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually suspect there is a straightforward way to use git-fu to construct a continuous `stable` branch from the release branches. Have to think about the details...

> I can't see how to well do changes that are specific to a stable branch. For example, a CVE might be solved by update on master and by a patch on stable.

I suppose that when you make the same "logical" change on two branches in different ways, then this will be a conflict to resolve when you merge (release.) So there will still be conflicts but maybe/hopefully 30 instead of 300?
