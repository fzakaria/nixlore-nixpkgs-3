From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General fixupPhase patchShebangs strategy is in conflict with OS X (and BSD flavor) for wrapped interpreter
Date: Sat, 18 Jul 2015 11:10:20 +0000
Message-ID: <2146.c122530595@nixpkgs.nixlore.dev>
In-Reply-To: <2146@nixpkgs.nixlore.dev>
References: <2146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2146#issuecomment-122530595
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe /usr/bin/env bash should be replaced directly by nix-store/bash
instead of nix-store/env nix-store/bash. Not a general solution, but solves
the problem.

On Sat, Jul 18, 2015 at 12:59 PM, Vladimír Čunát notifications@github.com
wrote:

> I'd think it's the kernel, but it might be cut on multiple places at once.
> http://stackoverflow.com/questions/10813538/shebang-line-limit-in-bash-and-linux-kernel
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/2146#issuecomment-122530012.

## 

NixOS Linux http://nixos.org
