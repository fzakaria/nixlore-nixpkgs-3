From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mysql: ensureUsers should allow "with grant option"
Date: Fri, 15 Mar 2019 15:55:10 +0000
Message-ID: <50403.c473341128@nixpkgs.nixlore.dev>
In-Reply-To: <50403@nixpkgs.nixlore.dev>
References: <50403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50403#issuecomment-473341128
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your use case makes sense, I'd totaly use these options to provision real users as well if that is required, and not only users for services.

I don't have this use case though, and many other things I still need to upstream that I actually use and therefore are of higher priority for me, sorry. My proposal isn't that hard to implement though, it's just time-consuming to find the nooks & crannies, to test and to properly deprecate / handle the old string way. If anyone else wants to tackle this first, I'll hapilly review the changes.
