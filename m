From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $PYTHONPATH is not set when using nix-shell and pythonFull
Date: Sat, 26 Apr 2014 10:54:52 +0000
Message-ID: <2411.c41465775@nixpkgs.nixlore.dev>
In-Reply-To: <2411@nixpkgs.nixlore.dev>
References: <2411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2411#issuecomment-41465775
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you need $PYTHONPATH for? The wrapper finds its modules without any additional configuration. That is its only purpose.

Domen Kožar notifications@github.com wrote:

> People expect python27Full to behave just like python27, but with modules.
> 
> —
> Reply to this email directly or view it on GitHub.￼
