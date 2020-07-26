From: "barryfm" <barryfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeglut/Haskell problem
Date: Sun, 26 Jul 2020 21:26:11 +0000
Message-ID: <32280.c664042577@nixpkgs.nixlore.dev>
In-Reply-To: <32280@nixpkgs.nixlore.dev>
References: <32280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32280#issuecomment-664042577
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to to reopen this issue, since the maintainer doesn't seem to care.

The Haskell package was fixed by patching around the issue.  The other dependent packages seem to just be left broken or also patch around the problem.  I just use my own nix setup which is attached, in case someone is interested.
[freeglut.txt](https://github.com/NixOS/nixpkgs/files/4978597/freeglut.txt)
