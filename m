From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdb does not work on macOS Mojave
Date: Fri, 30 Nov 2018 18:59:18 +0000
Message-ID: <51293.c443304518@nixpkgs.nixlore.dev>
In-Reply-To: <51293@nixpkgs.nixlore.dev>
References: <51293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51293#issuecomment-443304518
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice that there is a fix available! If you open a PR with that patch, we can definitely get it into unstable.

This sounds like the same issue I was running in to with otool:

https://github.com/tpoechtrager/cctools-port/issues/60

For now, at least, it looks like binutils is quicker to update than Apple!
