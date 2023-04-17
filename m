From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env uses a ton of memory
Date: Mon, 17 Apr 2023 12:01:56 +0000
Message-ID: <38635.c1511210019@nixpkgs.nixlore.dev>
In-Reply-To: <38635@nixpkgs.nixlore.dev>
References: <38635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-1511210019
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was thinking of using `nix-env` to install some dependencies on my machines as I often juggle between Linux and Mac OS and `nixpkgs` is by far the most up-to-date packages repository as well as making clean installs compared to `brew`.
> 
> But like many people here `nix-env` crashes my 1Gb servers and forces me to fallback to other package managers with outdated/missing packages.
> 
> Is there any way to limit the RAM usage of `nix-env` somehow, particularly when only installing binary packages with specific versions?

A simple work around is to just use a swap. Which can be done with a few commands. I do this all the time on a server with 0 issues.
