From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitit is broken
Date: Thu, 07 Dec 2017 23:37:30 +0000
Message-ID: <32377.c350128253@nixpkgs.nixlore.dev>
In-Reply-To: <32377@nixpkgs.nixlore.dev>
References: <32377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32377#issuecomment-350128253
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has probably already been fixed upstream. See jgm/gitit#608.
For me at least, doing `stack build --nix --nix-packages zlib` from source works fine.
We'll have to convince @jgm to release a new version on Hackage.
