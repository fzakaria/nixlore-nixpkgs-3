From: "nmikhailov" <nmikhailov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: linux file capabilities
Date: Thu, 12 Mar 2015 14:21:04 +0000
Message-ID: <6768.c78488150@nixpkgs.nixlore.dev>
In-Reply-To: <6768@nixpkgs.nixlore.dev>
References: <6768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-78488150
X-GitHub-Login: nmikhailov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There definetly will be security problems if we just let everyone set caps
in nix store, I think you can effectively have suid analog with
capabilities.
On Mar 12, 2015 8:00 PM, "lethalman" notifications@github.com wrote:

> You can still create a wrapper with execve and set the caps to be
> inherited, no?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-78484317.
