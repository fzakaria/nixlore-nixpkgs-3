From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flake8-future-import: fix build on Python 3.7
Date: Thu, 06 Dec 2018 01:03:32 +0000
Message-ID: <51599.c444709773@nixpkgs.nixlore.dev>
In-Reply-To: <51599@nixpkgs.nixlore.dev>
References: <51599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51599#issuecomment-444709773
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing these errors on [hydra](https://nix-cache.s3.amazonaws.com/log/gxryhqr3dy79si2aa7lzcwa01vnpqr6l-python2.7-flake8-future-import-0.4.5.drv) before this so I guess we can ignore it

```
File "badsyntax_future3" not found.
File "badsyntax_future4" not found.
```
