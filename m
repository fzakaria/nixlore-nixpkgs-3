From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing KDE -> XFCE bricks installation
Date: Sat, 27 Aug 2016 11:42:34 +0000
Message-ID: <13927.c242912468@nixpkgs.nixlore.dev>
In-Reply-To: <13927@nixpkgs.nixlore.dev>
References: <13927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13927#issuecomment-242912468
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor, nope, I was deliberately trying to fix this issue.

I'm the problem was that the `/etc/nixos/configuration.nix` that was inside the image wasn't the same as the one that was used to generate the image. For instance the one in the image didn't have a `demo` user…

Feel free to reopen if you can reproduce the issue but I think it's fixed.
