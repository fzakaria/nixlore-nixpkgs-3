From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot find `~/.config/nixpkgs/config.nix` by following the documentation in `python.section.md`
Date: Sat, 09 May 2020 15:45:01 +0000
Message-ID: <87094.c626194963@nixpkgs.nixlore.dev>
In-Reply-To: <87094@nixpkgs.nixlore.dev>
References: <87094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87094#issuecomment-626194963
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In particular, I think we should move the documentation about the ad-hoc python environments with nix-shell up to the first section of the manual, since that's what people will want to start with when playing for the first time

They are at the top? All that is before is some general introduction to Python in Nixpkgs, and how to install a *permanent* environment instead of a *temporary* environment. Those two could be swapped but I don't really see the point of that.

What is definitely needed though is updating all references to old Python versions to newer Python versions. It's not nice when following examples you're building a lot of packages.
