From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dipy: init at 1.1.1
Date: Wed, 25 Mar 2020 14:44:26 +0000
Message-ID: <83359.c603880007@nixpkgs.nixlore.dev>
In-Reply-To: <83359@nixpkgs.nixlore.dev>
References: <83359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83359#issuecomment-603880007
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know why I'm mentioned, but can you run some tests at least? Other
than just import checks?

Drew Risinger

On Wed, Mar 25, 2020 at 10:10 AM Ben Darwin <notifications@github.com>
wrote:

> Motivation for this change Things done
>
>    - Tested using sandboxing (nix.useSandbox
>    <http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox> on
>    NixOS, or option sandbox in nix.conf
>    <http://nixos.org/nix/manual/#sec-conf-file> on non-NixOS linux)
>    - Built on platform(s)
>       - NixOS
>       - macOS
>       - other Linux distributions
>    - [NA] Tested via one or more NixOS test(s) if existing and applicable
>    for the change (look inside nixos/tests
>    <https://github.com/NixOS/nixpkgs/blob/master/nixos/tests>)
>    - [NA] Tested compilation of all pkgs that depend on this change using nix-shell
>    -p nixpkgs-review --run "nixpkgs-review wip"
>    - Tested execution of all binary files (usually in ./result/bin/)
>    - Determined the impact on package closure size (by running nix
>    path-info -S before and after)
>    - Ensured that relevant documentation is up to date
>    - Fits CONTRIBUTING.md
>    <https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md>.
>
> cc @lheckemann <https://github.com/lheckemann> @drewrisinger
> <https://github.com/drewrisinger>
> ------------------------------
> You can view, comment on, or merge this pull request online at:
>
>   https://github.com/NixOS/nixpkgs/pull/83359
> Commit Summary
>
>    - python3Packages.dipy: init at 1.1.1
>
> File Changes
>
>    - *A* pkgs/development/python-modules/dipy/default.nix
>    <https://github.com/NixOS/nixpkgs/pull/83359/files#diff-4336360be21e2369d6c3a1a7d375d3e3>
>    (83)
>    - *M* pkgs/top-level/python-packages.nix
>    <https://github.com/NixOS/nixpkgs/pull/83359/files#diff-2afbba83e1b14f9e0c304c769831a0e2>
>    (2)
>
> Patch Links:
>
>    - https://github.com/NixOS/nixpkgs/pull/83359.patch
>    - https://github.com/NixOS/nixpkgs/pull/83359.diff
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/83359>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ACNZYI26F46P6UWISOJMV7LRJIGD7ANCNFSM4LTPAMYQ>
> .
>
