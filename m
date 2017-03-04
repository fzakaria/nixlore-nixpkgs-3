From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undmg: 1.0.2 -> 1.0.3
Date: Sat, 04 Mar 2017 15:14:13 +0000
Message-ID: <23462.c284157485@nixpkgs.nixlore.dev>
In-Reply-To: <23462@nixpkgs.nixlore.dev>
References: <23462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23462#issuecomment-284157485
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't think it was needed but will add back

Sent from my iphone

On Mar 4, 2017, 3:58 AM -0600, Daiderd Jordan <notifications@github.com>, wrote:
>
> @LnL7 commented on this pull request.
>
>
> In pkgs/tools/archivers/undmg/default.nix (https://github.com/NixOS/nixpkgs/pull/23462#discussion_r104284640):
>
> > }; buildInputs = [ zlib bzip2 ]; - setupHook = ./setup-hook.sh;
>
> Why did you remove the setupHook? It enables packages fetch dmg sources when this package is added to their buildInputs (eg. musescore (https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/musescore/darwin.nix#L14-L19)).
>
>
> In pkgs/tools/archivers/undmg/default.nix (https://github.com/NixOS/nixpkgs/pull/23462#discussion_r104284802):
>
> > homepage = https://github.com/matthewbauer/undmg; description = "Extract a DMG file"; - license = stdenv.lib.licenses.gpl3; - platforms = stdenv.lib.platforms.all; + license = licenses.gpl3; + platforms = platforms.all;
>
> You can add me to the maintainers, and perhaps also @matthewbauer (https://github.com/matthewbauer) since it's his package.
>
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub (https://github.com/NixOS/nixpkgs/pull/23462#pullrequestreview-25118891), or mute the thread (https://github.com/notifications/unsubscribe-auth/AAHL77jVQoCUryJjzGkIcknHQq05jvhAks5riTXXgaJpZM4MSyBG).
>
>
>
