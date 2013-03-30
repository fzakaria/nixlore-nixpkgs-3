From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Perl
Date: Sat, 30 Mar 2013 10:40:37 +0000
Message-ID: <421.c15672552@nixpkgs.nixlore.dev>
In-Reply-To: <421@nixpkgs.nixlore.dev>
References: <421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421#issuecomment-15672552
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very good initiative! I guess it should go straight to stdenv-udpates, no?

On Sat, Mar 30, 2013 at 03:25:56AM -0700, Vladimír Čunát wrote:

> Two commits of independent changes, bundled together to minimize stdenv rebuilds:
> - more purity, attempt to fix #386
> - enabling most tests (perl is very important to us, we should check it as much as possible)
> 
> I tested this via building stdenv on linux-x86_64, both applied to master and stdenv-updates.
> You can merge this Pull Request by running:
> 
>   git pull https://github.com/vcunat/nixpkgs p/perl
> 
> Or you can view, comment on it, or merge it online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/421
> 
> -- Commit Summary --
> - perl: modify patch for better purity
> - perl: enable doCheck, almost all tests work for me
> 
> -- File Changes --
> 
> ```
> M pkgs/development/interpreters/perl/5.16/default.nix (12)
> M pkgs/development/interpreters/perl/5.16/no-sys-dirs.patch (113)
> ```
> 
> -- Patch Links --
> 
> https://github.com/NixOS/nixpkgs/pull/421.patch
> https://github.com/NixOS/nixpkgs/pull/421.diff
