From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage is not very nix-ish
Date: Tue, 01 Dec 2015 23:45:43 +0000
Message-ID: <11144.c161133535@nixpkgs.nixlore.dev>
In-Reply-To: <11144@nixpkgs.nixlore.dev>
References: <11144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11144#issuecomment-161133535
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I know, there is no way to tell cargo how to use an already-built library.

I'd make these two simplish requests of them:
- Allow configuring/building dependencies with a downstream lockfile
- Allow an _unstable_ way to pass arbitrary flags to rustc without cargo complaining.

Then we should be to do the rest ourselves.
