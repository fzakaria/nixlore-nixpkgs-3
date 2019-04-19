From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 363 -> 572 (2017-04-21 -> 2019-03-26)
Date: Fri, 19 Apr 2019 04:41:15 +0000
Message-ID: <58439.c484765620@nixpkgs.nixlore.dev>
In-Reply-To: <58439@nixpkgs.nixlore.dev>
References: <58439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58439#issuecomment-484765620
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me.

[X] reviewed the diff and commit messages
Well formed - pretty boring version bump
[X] made sure ofBorg build succeeded for all applicable platforms
It technically timed out for x86_64 linux, but it works on my box so I think that may be spurious
[X] run nix-review for a reasonable amount of time without any failures (or marked preexisting failures as broken)
nix-review worked, and the output binary could trace a command.
