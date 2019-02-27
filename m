From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papis: 0.7.5 -> 0.8.1
Date: Wed, 27 Feb 2019 20:32:33 +0000
Message-ID: <56463.c468019061@nixpkgs.nixlore.dev>
In-Reply-To: <56463@nixpkgs.nixlore.dev>
References: <56463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56463#issuecomment-468019061
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good but I think can be improved a bit:

* release notes mention bash/zsh completions-- I admit I haven't read
  the docs but if these are meant to be installed they don't appear to
  be.
* 0.8.1 was tagged a short time ago, probably a bugfix since so quick?

https://github.com/papis/papis/releases/tag/v0.8.1

On Wed, 27 Feb 2019 05:45:25 -0800, Robert Schütz <notifications@github.com> wrote:
> ###### Motivation for this change
>
>
> ###### Things done
>
>
>
> - [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
> - Built on platform(s)
>    - [x] NixOS
>    - [ ] macOS
>    - [ ] other Linux distributions
> - [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
> - [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
> - [x] Tested execution of all binary files (usually in `./result/bin/`)
> - [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
> - [ ] Assured whether relevant documentation is up to date
> - [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
>
> ---
>
> cc@teto @dtzWill @nico202
> You can view, comment on, or merge this pull request online at:
>
>   https://github.com/NixOS/nixpkgs/pull/56463
>
> -- Commit Summary --
>
>   * papis: 0.7.5 -> 0.8
>
> -- File Changes --
>
>     M pkgs/tools/misc/papis/default.nix (28)
>
> -- Patch Links --
>
> https://github.com/NixOS/nixpkgs/pull/56463.patch
> https://github.com/NixOS/nixpkgs/pull/56463.diff
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/56463
Non-text part: text/html
