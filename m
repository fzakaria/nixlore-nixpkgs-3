From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape fails with argument list too long
Date: Wed, 27 Jun 2018 23:08:33 +0000
Message-ID: <42093.c400857732@nixpkgs.nixlore.dev>
In-Reply-To: <42093@nixpkgs.nixlore.dev>
References: <42093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42093#issuecomment-400857732
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this problem on multiple other packages on macOS, e.g., `stack` and a few of my own Haskell packages that I build with Nix. Does this mean I need to add `strictDeps = true` to all of these packages? If so, that doesn't seem like a robust fix.

*edit*: the breakage seems to have occurred sometime after commit 91ca88b3e6b4d57640c213e755077b2d93d0a8bd  and before commit d91c70171fb96ee42f10b2d447430b8a9cc576a8
