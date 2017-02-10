From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we undeprecate/unlock the wiki?
Date: Fri, 10 Feb 2017 15:56:30 +0000
Message-ID: <22599.c278982167@nixpkgs.nixlore.dev>
In-Reply-To: <22599@nixpkgs.nixlore.dev>
References: <22599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22599#issuecomment-278982167
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reviewing documentation up front is great (but I wish y'all would acknowledge the costs of it 

Is it high? I recall claims that people don't like writing docs, so if that really is the case, we likely won't have much to review.

>  We need ongoing, post-submission review/maintenance of documentation

Absolutely.

> I'd argue that as time progresses, the maintenance becomes the bigger burden, and looks very similar in a wiki and a PR-based system, except that the latter one has more friction.

Exactly which friction? Creating a PR, or the reviewing? If you use a Wiki, you have to use a website, make all your changes at once, or they'll be lost. If we use a GH-based wiki, you can do the *exact same thing with the webeditor*, but you also have the possibility to clone and make changes locally. 

The only difference that remains is the reviewing. Here I think having [a bot that merges PR's of maintainers](https://github.com/kragniz/nixbot) is a solution to reduce the friction for maintainers of articles.
