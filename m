From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unrar license change added a non-free dependency to calibre
Date: Sat, 02 Jan 2016 17:30:39 +0000
Message-ID: <12091.c168410833@nixpkgs.nixlore.dev>
In-Reply-To: <12091@nixpkgs.nixlore.dev>
References: <12091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12091#issuecomment-168410833
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, just for clarity: it was always unfree but just not correctly marked as such?

Essentially yes.

> The wording makes it sound like a regression, [...]

It _did_ break my system configuration because I do not have `allowUnfree` set, but still have calibre in my system packages.

> Or 3. Both: add an unrarSupport parameter (false by default) and set the licence accordingly.

This seems like a good idea. I'll prepare a PR.
