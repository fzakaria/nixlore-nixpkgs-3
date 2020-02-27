From: "brkorb" <brkorb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: fix build reproducibility issues
Date: Thu, 27 Feb 2020 18:35:29 +0000
Message-ID: <66552.c592111139@nixpkgs.nixlore.dev>
In-Reply-To: <66552@nixpkgs.nixlore.dev>
References: <66552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66552#issuecomment-592111139
X-GitHub-Login: brkorb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is *FIVE* years old. I've retired since then, by the way. I'll
add a configure option that will allow you to fiddle the timeout, all I
have to do is figure out how the configure process changed over the years
so I can once again configure and build from the source repo. Right now,
configure has gotten so clever that I cannot get it working.

On Thu, Feb 27, 2020 at 8:22 AM Benno Fünfstück <notifications@github.com>
wrote:

> It may be a good idea to use a larger value for the timeout, to ensure
> builds are not failing due to the timeout even on slower platforms. Debian
> used 78: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=794892.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/66552?email_source=notifications&email_token=AAJPOOGUWDFFAUZE3GUXULTRE7SCPA5CNFSM4ILHC4KKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOENE6YSQ#issuecomment-592047178>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAJPOOHE45SN43SXGEHMB5LRE7SCPANCNFSM4ILHC4KA>
> .
>

--
 - Bruce
