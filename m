From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3-gaps: init at 4.12
Date: Sun, 05 Jun 2016 13:56:45 +0000
Message-ID: <15917.c223814441@nixpkgs.nixlore.dev>
In-Reply-To: <15917@nixpkgs.nixlore.dev>
References: <15917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15917#issuecomment-223814441
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I agree. I just ran `nix-shell -p nox --run "nox-review wip --against master"` on my machine and everything went fine. So the problem is probably not nox, but maybe travis? My educated guess is that file permissions are somehow reset during unpacking the sources.

I'm going to remove that last commit again, so if you like you can merge the PR. Or you can use it for debugging travis ;-)
