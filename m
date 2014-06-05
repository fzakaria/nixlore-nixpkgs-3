From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Thu, 05 Jun 2014 00:08:11 +0000
Message-ID: <2821.c45167714@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45167714
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan That makes sense, great explanation.

I only came across this issue because I wanted to get the benefits of mutableUsers = false, but without me needing to come up with some uid/gid. At the time, I did not know what uids/gids already existed in the system, so I was not sure whether specifying a particular uid/gid would conflict with any reserved ids.
