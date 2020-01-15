From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages causes nix-shell to be impure
Date: Wed, 15 Jan 2020 01:59:04 +0000
Message-ID: <77579.c574459849@nixpkgs.nixlore.dev>
In-Reply-To: <77579@nixpkgs.nixlore.dev>
References: <77579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77579#issuecomment-574459849
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh could you reopen, or should I move discussion to discourse?

Another downside of current approach is the shell has to be re-built each time it's run in a new working directory, even if there are no python packages in that directory. This is particularly painful for me as I'm using the shell as a shebang script

Edit: apologies, this is not true--the shell does not have to be re-built in each working directory
