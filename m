From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf: 1.2 -> 1.3
Date: Fri, 24 Mar 2017 16:14:32 +0000
Message-ID: <24105.c289068721@nixpkgs.nixlore.dev>
In-Reply-To: <24105@nixpkgs.nixlore.dev>
References: <24105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24105#issuecomment-289068721
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is only one binary that doesn't work as it is missing a dep we don't have packaged

Sent from my iphone

On Mar 24, 2017, 10:27 AM -0500, Michael Raskin <notifications@github.com>, wrote:
>
> @7c6f434c commented on this pull request.
>
>
> In pkgs/applications/misc/direwolf/default.nix (https://github.com/NixOS/nixpkgs/pull/24105#discussion_r107929330):
>
> > }; buildInputs = [ - unzip alsaLib - ]; + espeak perl python + ] optional stdenv.isLinux alsaLib;
>
> Does the updated version evaluate? Looks like a typo (missed ++ and I would probably put parentheses around optional call)
>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub (https://github.com/NixOS/nixpkgs/pull/24105#pullrequestreview-28933308), or mute the thread (https://github.com/notifications/unsubscribe-auth/AAHL7-C05poPBIKPzR90Q-8KQn8Gq-iDks5ro-DXgaJpZM4Mh92R).
>
>
>
