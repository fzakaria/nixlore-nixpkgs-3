From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: add setupHook for deterministic build of .pyc in dependents
Date: Fri, 19 May 2017 12:26:01 +0000
Message-ID: <25707.c302689163@nixpkgs.nixlore.dev>
In-Reply-To: <25707@nixpkgs.nixlore.dev>
References: <25707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25707#issuecomment-302689163
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `setupHook` is of course also ran when using Python in a `nix-shell` and thus also when using `nix-shell` as shebang. If anyone runs a server from a script running through `nix-shell`, then that server will be at risk. That will have to be documented.
