From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: telepresence doesn't build due to fuse dependency
Date: Wed, 11 Aug 2021 08:21:03 +0000
Message-ID: <57680.c896613034@nixpkgs.nixlore.dev>
In-Reply-To: <57680@nixpkgs.nixlore.dev>
References: <57680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57680#issuecomment-896613034
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Telepresence v2 is now the official version](https://www.telepresence.io/announcing-telepresence-2/). 
Telepresence v1 probably won't be maintained any more.
There's already a nix package for it `telepresence2` ( since https://github.com/NixOS/nixpkgs/pull/119063 ) so I suggest everyone to look into using that instead.

Eventually I think we'll mark the `telepresence` package as an alias for `telepresence2` (or is it the other way around? not sure how things like this are usually handled)
