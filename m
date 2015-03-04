From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Travis build fails more often than it doesn't
Date: Wed, 04 Mar 2015 14:19:31 +0000
Message-ID: <6652.c77165068@nixpkgs.nixlore.dev>
In-Reply-To: <6652@nixpkgs.nixlore.dev>
References: <6652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6652#issuecomment-77165068
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, if it's a legitimate failure then whoever broke it should probably fix
it! My main issue is that I don't know when it's legitimate so I mostly
ignore it, and I expect that whoever broke it in the first place probably
did the same.

On Wednesday, March 4, 2015, Georges Dubus notifications@github.com wrote:

> Hello there
> 
> The travis job check that the tarball still build (nix-build
> pkgs/top-level/release.nix -A tarball), but this has been broken for a
> month. Also, on my local machine, this requires 2Go of RAM, so it fails on
> travis which is much more limited.
> 
> As a quick fix, I'll disable that check, but I think those two problems
> should also be fixed.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6652#issuecomment-77164743.
