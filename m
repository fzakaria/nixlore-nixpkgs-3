From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] nixos/release-combined; migrate constituents list to strings
Date: Thu, 20 Feb 2020 12:36:45 +0000
Message-ID: <80454.c588999992@nixpkgs.nixlore.dev>
In-Reply-To: <80454@nixpkgs.nixlore.dev>
References: <80454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80454#issuecomment-588999992
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is  the error that made me open this. Eelco suggested that we do this
change on IRC.

On Thu, Feb 20, 2020, 12:09 PM Vladimír Čunát <notifications@github.com>
wrote:

> I see no objections.
>
> The 19.09 jobset has been unable to evaluate for a week; I'm not sure why,
> perhaps this is "the error"?
>
> error: unexpected EOF reading a line
>
> Perhaps it is some kind of resource exhaustion and merging this will fix
> that 🤷‍♀
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/80454?email_source=notifications&email_token=AAE365CMWJEQBCVCKQKEUQLRDZQHVA5CNFSM4KXIP5C2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEMNOTWY#issuecomment-588966363>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAE365H5LQHEYNRDO2EYNBLRDZQHVANCNFSM4KXIP5CQ>
> .
>
