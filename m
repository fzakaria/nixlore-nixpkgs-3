From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PYTHONPATH handling in neovim breaks YouCompleteMe
Date: Mon, 08 Jul 2019 17:17:36 +0000
Message-ID: <64048.c509314884@nixpkgs.nixlore.dev>
In-Reply-To: <64048@nixpkgs.nixlore.dev>
References: <64048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64048#issuecomment-509314884
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take a look when i get home. I mean, [python2 is being phased out soon](https://pythonclock.org/), so if it's just compatible upgrades among the packages in the ycmd closure, then it shouldn't be too much of an issue. 

I was hoping that bumping the ycmd to python3 would be enough.
