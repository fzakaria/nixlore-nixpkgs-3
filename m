From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Mon, 10 Feb 2020 08:22:20 +0000
Message-ID: <77578.c584006803@nixpkgs.nixlore.dev>
In-Reply-To: <77578@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#issuecomment-584006803
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep LGTM and improve the test suite at a later stage

On Mon, Feb 10, 2020, 09:15 Lucas Savva <notifications@github.com> wrote:

> @flokli <https://github.com/flokli> in general I found these acme tests
> to be a bit too complex. I would love to rewrite the whole lot of them and
> incorporate some Apache based tests too, but I can't do that today. I feel
> that given that there is at least a working test for DNS-01 and the
> numerous production instances of this code now running that it is stable
> for 20.03
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/77578?email_source=notifications&email_token=AAEZNI2GHLEBHL6W6FGFFMTRCEEIRA5CNFSM4KF2BI5KYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOELHTF7I#issuecomment-584004349>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNI7BVEKDKZMO2HZKIJTRCEEIRANCNFSM4KF2BI5A>
> .
>
