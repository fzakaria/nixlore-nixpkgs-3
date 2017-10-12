From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: single binary build
Date: Thu, 12 Oct 2017 06:00:57 +0000
Message-ID: <16406.c336029168@nixpkgs.nixlore.dev>
In-Reply-To: <16406@nixpkgs.nixlore.dev>
References: <16406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16406#issuecomment-336029168
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So… are you saying the downsides of this change outweigh the upsides, and
we should revert?

On Wed, Oct 11, 2017, 5:26 PM Vladimír Čunát <notifications@github.com>
wrote:

> AFAIK saving those ~10 MB is the only advantage. I suspect real embedded
> systems will prefer busybox anyway.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/16406#issuecomment-335849023>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlvA9wCH2aazijBM57aTVFZrkY-6jks5srN4mgaJpZM4I7InT>
> .
>
