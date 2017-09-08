From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Python: several fixes
Date: Fri, 08 Sep 2017 17:02:14 +0000
Message-ID: <28884.c328159525@nixpkgs.nixlore.dev>
In-Reply-To: <28884@nixpkgs.nixlore.dev>
References: <28884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28884#issuecomment-328159525
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As usual: other package upgrades. Someone should go through the whole Oslo
thing if they want to keep it alive.

On Sep 8, 2017 18:35, "Daniel Peebles" <notifications@github.com> wrote:

> *@copumpkin* commented on this pull request.
> ------------------------------
>
> In pkgs/development/python-modules/oslo-config/default.nix
> <https://github.com/NixOS/nixpkgs/pull/28884#discussion_r137835234>:
>
> > @@ -19,4 +19,7 @@ buildPythonPackage rec {
>    postPatch = ''
>      substituteInPlace requirements.txt --replace "argparse" ""
>    '';
> +
> +  # Requires a bunch of new packages
> +  meta.broken = true;
>
> How did this one become broken when it worked before?
>
> —
> You are receiving this because you modified the open/close state.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/28884#pullrequestreview-61558487>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ACB873shQKdMMoooDAt-0WGCckWHPv-5ks5sgWzugaJpZM4PK192>
> .
>
