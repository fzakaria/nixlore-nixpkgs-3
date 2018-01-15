From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerabilty Roundup 32
Date: Mon, 15 Jan 2018 08:17:56 +0000
Message-ID: <33826.c357610869@nixpkgs.nixlore.dev>
In-Reply-To: <33826@nixpkgs.nixlore.dev>
References: <33826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33826#issuecomment-357610869
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I think it would be worthwhile to scan both master and 17.09. The resulting actions may be different for both - in master it is usually best to bump the version (if there is an upstream release), while in 17.09 we'll tend to backport patches.

I'll try this approach the next time and we will see how far it goes.
