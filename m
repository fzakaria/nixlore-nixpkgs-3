From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-github?
Date: Sat, 07 Jan 2017 12:37:18 +0000
Message-ID: <21732.c271081409@nixpkgs.nixlore.dev>
In-Reply-To: <21732@nixpkgs.nixlore.dev>
References: <21732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21732#issuecomment-271081409
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no such wrapper, but I would be happy to merge it.
It would be a thin shell wrapper around `fetchzip`. The wrapper could also implement the following targets:

- fetchFromBitbucket
- fetchFromGitLab
- fetchFromSavannah

Implementation details can be looked up here:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L194
