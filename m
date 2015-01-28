From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Glibc with shell
Date: Wed, 28 Jan 2015 14:25:44 +0000
Message-ID: <4998.c71842209@nixpkgs.nixlore.dev>
In-Reply-To: <4998@nixpkgs.nixlore.dev>
References: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998#issuecomment-71842209
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra there's what to do about the particular issue this PR is addressing, where "do nothing" might be a reasonable third option.

But when deciding what to do about _communicating_ that decision, I don't think "do nothing" is a viable option if you want people to not quit in despair as @shlevy has now done. If you come out and tell him, "yo, shlevy, I appreciate all the work you put into this, but it really doesn't seem that bad or worth the additional complexity. Would you be really disappointed if we closed this?" I see that as strictly better than what happened here. Sure, it'll be disappointing in this instance that it gets closed, but at least he gets the feedback and doesn't have to feel like he's sending PRs into a vacuum.

Given that the exact same thing has happened in several other PRs, this seems like a problem. In all of those like this one, the "do nothing" code response might have been fine, but the "do nothing" people response was enough to accumulate and convince him that contributing to this project was a waste of his time.
