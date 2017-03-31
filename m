From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-color: 2.7-2016-09-17 -> 2.7-2017-04-01; Closes #24450
Date: Fri, 31 Mar 2017 02:11:16 +0000
Message-ID: <24493.c290596187@nixpkgs.nixlore.dev>
In-Reply-To: <24493@nixpkgs.nixlore.dev>
References: <24493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24493#issuecomment-290596187
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crap didn't think about that will fix tomorrow

Sent from my iphone

On Mar 30, 2017, 9:10 PM -0500, Tim Steinbach <notifications@github.com>, wrote:
>
> @NeQuissimus requested changes on this pull request.
>
>
> In pkgs/applications/window-managers/i3/lock-color.nix (https://github.com/NixOS/nixpkgs/pull/24493#discussion_r109075795):
>
> > name = "i3lock-color-${version}"; - src = fetchFromGitHub {
>
> Does this not turn this whole thing into a different piece of software?
> Now you pull i3lock without the colour extensions from i3lock-color.
>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub (https://github.com/NixOS/nixpkgs/pull/24493#pullrequestreview-30154133), or mute the thread (https://github.com/notifications/unsubscribe-auth/AAHL7yCvQIVB79TkFa2arLDM1mjMLJ8vks5rrGB8gaJpZM4MvCOs).
>
>
>
