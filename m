From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim does not work on macOS 10.12 Sierra
Date: Wed, 07 Dec 2016 18:52:32 +0000
Message-ID: <18466.c265536820@nixpkgs.nixlore.dev>
In-Reply-To: <18466@nixpkgs.nixlore.dev>
References: <18466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18466#issuecomment-265536820
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anyone else still having this issue?  I'm a relative nix beginner, but I've tried various combinations of the `config.nix` suggestion posted by nhooyr without luck (with or without Jemalloc 4.3.1).

What I've done so far:
```
$ nix-channel --update
$ nix-env -u
$ nix-env -i neovim
```
with a package override building neovim-0.1.7 with and without jeMalloc (same results).  What am I doing wrong?
