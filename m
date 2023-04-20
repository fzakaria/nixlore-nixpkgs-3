From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mount option x-systemd.makefs fails due to hardcoded path
Date: Thu, 20 Apr 2023 22:50:00 +0000
Message-ID: <41180.c1517032899@nixpkgs.nixlore.dev>
In-Reply-To: <41180@nixpkgs.nixlore.dev>
References: <41180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41180#issuecomment-1517032899
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah... I did not realize that. I didn't pay attention to the usernames, lol.
I'll take a look at that implementation method, then!

On Fri, Apr 21, 2023, 12:38 AM Florian Klink ***@***.***>
wrote:

> Well, I was the one sending that patch upstream/ opening the PR ;-)
>
> We try to actively remove the number of patches we ship downstream in
> systemd (#80038 <https://github.com/NixOS/nixpkgs/issues/80038>). Which
> means, making this a proper patch, patching things the way upstream likes
> it will reduce the effort to just send it upstream afterwards.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/41180#issuecomment-1517026120>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABVHKB2U7WVXRBGRCWYLJ3XCG3GDANCNFSM4FCBNW6A>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
