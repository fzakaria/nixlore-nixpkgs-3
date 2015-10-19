From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris won't find libgmp when linking compiled binaries
Date: Mon, 19 Oct 2015 08:21:17 +0000
Message-ID: <10450.c149140579@nixpkgs.nixlore.dev>
In-Reply-To: <10450@nixpkgs.nixlore.dev>
References: <10450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10450#issuecomment-149140579
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The alternative is to wrap the Idris binary
> with a script that sets up the proper environment.

Ok. It's not such a scary thing.
I tried to export PATH = $PATH:/nix/store/[...]-gmp-5.1.3/lib and include
Nothing changed...
What PATH's i need to set?
