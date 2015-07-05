From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CONTRIBUTING.md: add some advice about testing (including tarball evaluation)
Date: Sun, 05 Jul 2015 16:02:24 +0000
Message-ID: <8645.c118635327@nixpkgs.nixlore.dev>
In-Reply-To: <8645@nixpkgs.nixlore.dev>
References: <8645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8645#issuecomment-118635327
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we just standardize on recommending people use `nox-review wip` before commiting the change?

Are we at the point where we already want fewer contributions? I am not
even sure how much disk space it would need for many apparently small 
updates (for example, when one of reverse dependencies has other large
dependencies untouched by the change).

Although looking at PR count, maybe yes, we want fewer PRs and
preferably from contributors who are confident enough to get commit
rights soon afterwards…
