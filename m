From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Set absolute sonames
Date: Tue, 09 Jun 2020 03:13:43 +0000
Message-ID: <45105.c641002316@nixpkgs.nixlore.dev>
In-Reply-To: <45105@nixpkgs.nixlore.dev>
References: <45105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45105#issuecomment-641002316
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would love to see us putting absolute paths into `DT_NEEDED`, that looks
like the cleanest solution to me.

On Tue, Jun 2, 2020 at 12:15 PM Linus Heckemann <notifications@github.com>
wrote:

> I definitely still want this to happen — if nobody else beats me to it,
> I'll have a look at reworking this to patch DT_NEEDED entries At Some
> Point™.
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/45105#issuecomment-637440267>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZULC7EZIKZKFVSH5VDRUTGKLANCNFSM4FP5XAXQ>
> .
>
