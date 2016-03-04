From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restrict nixpkgs
Date: Fri, 04 Mar 2016 14:58:31 +0000
Message-ID: <13625.c192311310@nixpkgs.nixlore.dev>
In-Reply-To: <13625@nixpkgs.nixlore.dev>
References: <13625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13625#issuecomment-192311310
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Creating and using (private) repositories depending on nixpkgs is easy and often used, IMHO. You just `import <nixpkgs>` and use it or transform in any way you like. The nix language is well-equipped for such things. Then it's enough to add multiple channels or extend your NIX_PATH by extra URLs.
>
> We could go and decentralize the purged packages, i.e. only maintain a list of extra repositories that the user might include, but it would seem an overkill to me ATM.

I think it could be a good idea to have a recommended way of structuring
a set of repos that all depend on nixpkgs and sometimes also on each
other (maybe even with circular repository dependencies).

Actually, this could later be useful if we actually decide to split
nixpkgs…
