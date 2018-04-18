From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal installer: support cloud-init
Date: Wed, 18 Apr 2018 05:18:17 +0000
Message-ID: <39088.c382264871@nixpkgs.nixlore.dev>
In-Reply-To: <39088@nixpkgs.nixlore.dev>
References: <39088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39088#issuecomment-382264871
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm that would make sense. In that case rolling our own would definitely be
the best option.

On Wed, Apr 18, 2018, 2:26 AM Tuomas Tynkkynen, <notifications@github.com>
wrote:

> Doesn't cloud-init block bootup until it manages to reach the metadata
> server? I can't recall exactly where I encountered that but IIRC it does.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/39088#issuecomment-382202018>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlvDs8o1fn8NLslX5EfqTyMh_1U1Iks5tpogzgaJpZM4TZEmQ>
> .
>
