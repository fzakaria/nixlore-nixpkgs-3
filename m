From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 2 network manager services linked - network manager does not start
Date: Thu, 03 Oct 2019 17:27:16 +0000
Message-ID: <69547.c538044149@nixpkgs.nixlore.dev>
In-Reply-To: <69547@nixpkgs.nixlore.dev>
References: <69547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69547#issuecomment-538044149
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quick Comment
> Why these obvious changes pass the testing and go into the stable?

I don't think we have any nixos tests for networkmanager, which is a definite issue.
And when I wrote
> I've checked, that commit hasn't made its way to master out of staging yet. So you won't have it, but I'm certain it fixes this issue.

I was expressing its integration status for master. This change was backported to stable and is currently present in the release branch.
