From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typora: 0.9.64 -> 0.9.68
Date: Sun, 31 Mar 2019 02:34:21 +0000
Message-ID: <58601.c478306346@nixpkgs.nixlore.dev>
In-Reply-To: <58601@nixpkgs.nixlore.dev>
References: <58601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58601#issuecomment-478306346
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for breakage! (I think it was me, but didn't check :innocent:)

Tested this, LGTM! Thanks!

On Sat, 30 Mar 2019 18:46:41 -0700, worldofpeace <notifications@github.com> wrote:
> ###### Commit Message
>
> Make the wrapping happen in postFixup
> or else the wrapper is incomplete.
> That was noted in #56533
>
> Closes https://github.com/NixOS/nixpkgs/pull/56533
>
> ###### Motivation for this change
> Finish https://github.com/NixOS/nixpkgs/pull/56533
>
> This fixes a crash (incomplete wrapper) so I will be porting to stable.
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
> - [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
> - [x] Tested execution of all binary files (usually in `./result/bin/`)
> - [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
> - [ ] Assured whether relevant documentation is up to date
> - [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
>
> ---
> cc @dtzWill
> You can view, comment on, or merge this pull request online at:
>
>   https://github.com/NixOS/nixpkgs/pull/58601
>
> -- Commit Summary --
>
>   * typora: 0.9.64 -> 0.9.68
>
> -- File Changes --
>
>     M pkgs/applications/editors/typora/default.nix (34)
>
> -- Patch Links --
>
> https://github.com/NixOS/nixpkgs/pull/58601.patch
> https://github.com/NixOS/nixpkgs/pull/58601.diff
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/58601
Non-text part: text/html
