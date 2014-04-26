From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $PYTHONPATH is not set when using nix-shell and pythonFull
Date: Sat, 26 Apr 2014 11:41:05 +0000
Message-ID: <2411.c41466546@nixpkgs.nixlore.dev>
In-Reply-To: <2411@nixpkgs.nixlore.dev>
References: <2411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2411#issuecomment-41466546
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$PYTHONPATH is how python finds packages and if you develop some software that depends on number of python pacakges (specified in buildInputs), that's how you get them to be available for use.
