From: "jackTaw88" <jackTaw88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "git-gui" is not inside gitAndTools.gitFull package
Date: Fri, 08 Feb 2019 16:33:54 +0000
Message-ID: <55071.c461862645@nixpkgs.nixlore.dev>
In-Reply-To: <55071@nixpkgs.nixlore.dev>
References: <55071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55071#issuecomment-461862645
X-GitHub-Login: jackTaw88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning 

- I have gitk and it works.

- gitk and git-gui are different: https://git-scm.com/docs/git-gui#_description

- I have also your "git-*" binaries on my path (git, gitk, git-shell ...)

- I don't know how to change the config "guiSupport = true;". I just install on my ubuntu 18.04 by this command:

> nix-env -iA nixpkgs.gitAndTools.gitFull
