From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableParallelBuilding should be enabled by default
Date: Mon, 29 Dec 2014 14:59:30 +0000
Message-ID: <5489.c68263996@nixpkgs.nixlore.dev>
In-Reply-To: <5489@nixpkgs.nixlore.dev>
References: <5489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5489#issuecomment-68263996
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we need to change nix-build so that when a build fails it says
something like "if you want to report this issue, copy-paste these
settings" and it would include things like chroot, parallel builds, git
commit etc. Then an `enableParallelBuildingByDefault` feature would be a
no-brainer.

Nix-build could also suggest settings for safer builds like temporarily
setting chroot etc.

On Mon, Dec 29, 2014, 15:01 Peter Simons notifications@github.com wrote:

> No, the cost is that users will report build errors to Nixpkgs maintainers
> that we cannot reproduce.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5489#issuecomment-68259357.
