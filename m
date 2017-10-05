From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: rewrite and add some options
Date: Thu, 05 Oct 2017 15:12:46 +0000
Message-ID: <30128.c334496341@nixpkgs.nixlore.dev>
In-Reply-To: <30128@nixpkgs.nixlore.dev>
References: <30128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30128#issuecomment-334496341
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah this is the change we talked about some time ago?
I'll definetely try tondo a review in the nsxt days:)

> On 5. Oct 2017, at 4:00 PM, WilliButz <notifications@github.com> wrote:
>
> Things done
>
> xautolock is now run as a user service
> added the killer and killertime options to the module
> added extraOptions for additional customization
>  Tested using sandboxing (nix.useSandbox on NixOS, or option build-use-sandbox in nix.conf on non-NixOS)
> Built on platform(s)
>  NixOS
>  macOS
>  Linux
>  Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)
>  Tested compilation of all pkgs that depend on this change using nix-shell -p nox --run "nox-review wip"
>  Tested execution of all binary files (usually in ./result/bin/)
>  Fits CONTRIBUTING.md.
> /cc @Ma27 @fpletz
>
> You can view, comment on, or merge this pull request online at:
>
>   https://github.com/NixOS/nixpkgs/pull/30128
>
> Commit Summary
>
> nixos/xautolock: rewrite and add some options
> File Changes
>
> M nixos/modules/services/x11/xautolock.nix (90)
> Patch Links:
>
> https://github.com/NixOS/nixpkgs/pull/30128.patch
> https://github.com/NixOS/nixpkgs/pull/30128.diff
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
