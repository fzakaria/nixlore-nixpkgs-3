From: "ilikeavocadoes" <ilikeavocadoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yadm: add missing dependencies
Date: Mon, 18 Nov 2019 11:38:06 +0000
Message-ID: <73615.c554978930@nixpkgs.nixlore.dev>
In-Reply-To: <73615@nixpkgs.nixlore.dev>
References: <73615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73615#issuecomment-554978930
X-GitHub-Login: ilikeavocadoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems reasonable.
> 
> By the way, what about `yadm encrypt`, that relies on GnuPG? Should it be an optional?

I'm not really sure. Git is really needed for basic functionality but GPG could be considered to be extra? What is the general Nixpkgs policy regarding optional dependencies?
