From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: make a python package
Date: Sun, 07 Jun 2015 21:24:31 +0000
Message-ID: <8209.c109800489@nixpkgs.nixlore.dev>
In-Reply-To: <8209@nixpkgs.nixlore.dev>
References: <8209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8209#issuecomment-109800489
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the pandoc dependency, I think that if we're building the python package this way, and not using the Makefile, that pandoc is not needed at all, and can be removed from the package altogether.

It's already not needed for building, it's only there in case someone wants to override the package with git source and generate the docs themselves. IMHO at that point they should also just add the pandoc dependency themselves  but that's how it is now…
