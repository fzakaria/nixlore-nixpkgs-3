From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not very helpful build error
Date: Sun, 27 Apr 2014 18:19:05 +0000
Message-ID: <2419.c41504288@nixpkgs.nixlore.dev>
In-Reply-To: <2419@nixpkgs.nixlore.dev>
References: <2419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2419#issuecomment-41504288
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, ok. Maybe I should learn how to use git bisect.. I did get to where I am by removing a bunch of packages that didn't download correctly. On my way down the rabbit hole I had to remove gimp, gutenprint(needs gimp), libreoffice, xournal, mupdf, dcraw, some fonts.. All of which complaining about network connectivity or results from intermittent failures, like bad SHAs.. Maybe I should rename this issue.
