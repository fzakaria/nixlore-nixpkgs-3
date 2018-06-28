From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Thu, 28 Jun 2018 06:56:44 +0000
Message-ID: <42631.c400932268@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400932268
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did that one already. Changed the "CXXFLAGS" var in the widget/gtk's
moz.build to exactly that. Also if you look in the output that I posted the
glib include is there.

On Thu, 28 Jun 2018, 08:46 Michael Raskin, <notifications@github.com> wrote:

> Maybe just brute-enforce the include path? We can calculate if from
> ${glib}, after all.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400930282>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAm_dMtROdUKGyBhTZe5Znqj_bKSAHlGks5uBHvggaJpZM4U4vdV>
> .
>
