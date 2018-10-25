From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport tor-browser-bundle-bin: 8.0.2 -> 8.0.3
Date: Thu, 25 Oct 2018 22:13:56 +0000
Message-ID: <49122.c433223510@nixpkgs.nixlore.dev>
In-Reply-To: <49122@nixpkgs.nixlore.dev>
References: <49122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49122#issuecomment-433223510
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 25 Oct 2018 14:12:28 -0700, Trolli Schmittlauch <notifications@github.com> wrote:
> reason: minor security update
>
> https://gitweb.torproject.org/builders/tor-browser-build.git/tree/projects/tor-browser/Bundle-Data/Docs/ChangeLog.txt?h=tbb-8.0.3-build1
> (cherry picked from commit 8324a938e7186a9526f794677f1a5c2544755961)
>
> ###### Motivation for this change
>
> Can people please start to backport security/ minor updates to the current stable, pretty please? Or was @dtzWill planning this anyways?

I was not planning it, dishonor on me :(.

Is there a tag or something that would flag this sort of thing?

As in, "This should be backported but I can't get to it
(with appropriate testing) but if anyone has a spare minute
this is important"?

Perhaps I just need to script something locally to automate
a rebase-onto/cherry-pick process to lower the barrier...

Don't mean to make excuses, just want to identify and remove
any friction between where we are now and where we should be :).

I'll start by trying to be better about this :<3:.

>
> ###### Things done
>
>
>
> - [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
> - Built on platform(s)
>    - [x] NixOS
>    - [ ] macOS
>    - [ ] other Linux distributions
> - [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
> - [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
> - [x] Tested execution of all binary files (usually in `./result/bin/`)
> - [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
> - [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
>
> ---
>
>
> You can view, comment on, or merge this pull request online at:
>
>   https://github.com/NixOS/nixpkgs/pull/49122
>
> -- Commit Summary --
>
>   * tor-browser-bundle-bin: 8.0.2 -> 8.0.3
>
> -- File Changes --
>
>     M pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix (6)
>
> -- Patch Links --
>
> https://github.com/NixOS/nixpkgs/pull/49122.patch
> https://github.com/NixOS/nixpkgs/pull/49122.diff
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/49122
Non-text part: text/html
