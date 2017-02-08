From: "samvher" <samvher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell sets $PYTHONPATH, normal environment does not
Date: Wed, 08 Feb 2017 13:54:11 +0000
Message-ID: <22548.c278334507@nixpkgs.nixlore.dev>
In-Reply-To: <22548@nixpkgs.nixlore.dev>
References: <22548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22548#issuecomment-278334507
X-GitHub-Login: samvher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I installed `CoVim` with Vundle - so I should use nix to install vim plugins?

When I look at the `CoVim` source code I don't actually see any reliance on `$PYTHONPATH` though, it simply calls `python` in a `vim` file. Also when I run `!which python` inside `vim` it gives me the same path that I get when running it `which python` in my regular shell, that makes it surprising to me that the environment is different.
