From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttylog: 0.26 -> 0.29
Date: Fri, 03 Mar 2017 01:29:57 +0000
Message-ID: <23417.c283837957@nixpkgs.nixlore.dev>
In-Reply-To: <23417@nixpkgs.nixlore.dev>
References: <23417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23417#issuecomment-283837957
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are referring to the version. It's personal preference. I always bracket variables

Sent from my iphone

On Mar 2, 2017, 7:13 PM -0600, Tobias Geerinckx-Rice <notifications@github.com>, wrote:
>
> @nckx commented on this pull request.
>
>
> In pkgs/tools/misc/ttylog/default.nix (https://github.com/NixOS/nixpkgs/pull/23417#discussion_r104070097):
>
> > src = fetchFromGitHub { owner = "rocasa"; repo = "ttylog"; - rev = version; - sha256 = "1xvqch1dwpl2d89n9cjcxhqbpvm50fspj5yn883wbii6dpg62p84"; + rev = "${version}";
>
> Why this change?
>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub (https://github.com/NixOS/nixpkgs/pull/23417#pullrequestreview-24885453), or mute the thread (https://github.com/notifications/unsubscribe-auth/AAHL73H5uns2WvZZbAPd2UAJfGEftjc8ks5rh2kdgaJpZM4MRvVh).
>
>
>
