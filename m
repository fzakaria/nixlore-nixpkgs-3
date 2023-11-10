From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash: cannot open help files
Date: Fri, 10 Nov 2023 08:33:34 +0000
Message-ID: <60361.c1805305634@nixpkgs.nixlore.dev>
In-Reply-To: <60361@nixpkgs.nixlore.dev>
References: <60361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60361#issuecomment-1805305634
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If an application shipped its help files as HTML and required you to have a web browser installed to view them, I think it would be silly to add a dependency on any specific web browser. Likewise with help files - if (at least theoretically) Yelp is just one of several possible help file viewers, I don't think it makes sense to add a dependency on it.

A better indication of what's wrong ("you need to install a help viewer" rather than "couldn't find the docs") *would* be nice, though, which I presume is only really doable upstream.
