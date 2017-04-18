From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages_4_x: remove in favor of nodePackages_6_x
Date: Tue, 18 Apr 2017 20:55:10 +0000
Message-ID: <25006.c294979612@nixpkgs.nixlore.dev>
In-Reply-To: <25006@nixpkgs.nixlore.dev>
References: <25006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25006#issuecomment-294979612
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still a couple of packages that require Node.js 4.x. Most
notably, there is the titanium CLI that only works with 4.x. Moreover, it
may also be desirable to use grunt in combination with Node.js/npm 2.x for
projects that are still using the old Node.js infrastructure.

Perhaps splitting the two JSON files providing a minimal 4.x package set
would be better than generating two expressions for the same packages, but
removing it completely will not work.

On Tue, Apr 18, 2017 at 8:29 PM, Jörg Thalheim <notifications@github.com>
wrote:

> @Mic92 <https://github.com/Mic92> requested your review on:
> NixOS/nixpkgs#25006 <https://github.com/NixOS/nixpkgs/pull/25006>
> nodePackages_4_x: remove in favor of nodePackages_6_x.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/25006#event-1047387944>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/ABGY92i5tDfdjB1Dq_DErvc8kde733Hvks5rxR0RgaJpZM4NA2nc>
> .
>
