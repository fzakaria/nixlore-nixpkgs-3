From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql service: change default data directory for 17.09
Date: Mon, 29 May 2017 21:25:18 +0000
Message-ID: <25931.c304733082@nixpkgs.nixlore.dev>
In-Reply-To: <25931@nixpkgs.nixlore.dev>
References: <25931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25931#issuecomment-304733082
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems more right to me than how it was, or any alternatives. I
disagree with your reasoning and don't understand why you feel so strongly
about this. If you patch it differently, then I suppose the location means
more to you than it does me. I prefer this location, but perhaps am biased
as my FTE is around MySQL automation.
On Mon, May 29, 2017 at 5:13 PM Peter Simons <notifications@github.com>
wrote:

> *Consistency* is a strong reason to move either MySQL to /var/db or
> Postgres to /var/lib. The first option requires *one* breaking change,
> the second option requires *two*. Therefore, this PR should have not been
> merged the way it was.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/25931#issuecomment-304731841>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAErrGA2AMc47NpblZSceFSGS-Ucylwoks5r-zTdgaJpZM4NhFNC>
> .
>
