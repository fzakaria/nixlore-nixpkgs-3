From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CONTRIBUTING.md: add some advice about testing (including tarball evaluation)
Date: Sun, 05 Jul 2015 17:22:17 +0000
Message-ID: <8645.c118639153@nixpkgs.nixlore.dev>
In-Reply-To: <8645@nixpkgs.nixlore.dev>
References: <8645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8645#issuecomment-118639153
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should we just standardize on recommending people use `nox-review wip` before commiting the change?
> 
> Are we at the point where we already want fewer contributions? ...

I'm not sure I understand. Are you saying that recommending nox-review will add an obstacle to people who want to contribute? It could be more of a recommendation than a hard requirement: "If you want to verify that your change doesn't break anything inadvertently you can use the nox-review tool [link to info]. Be sure to mention if you've already used this for testing when opening your PR". That could help us in the case where a PR looks reasonable, but Travis fails because of resource constraints.
