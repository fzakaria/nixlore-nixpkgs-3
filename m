From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: remove broken tests
Date: Tue, 04 Apr 2017 07:43:06 +0000
Message-ID: <24609.c291420588@nixpkgs.nixlore.dev>
In-Reply-To: <24609@nixpkgs.nixlore.dev>
References: <24609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24609#issuecomment-291420588
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's related to sandboxing. The vsphere tests assume that there is a /tmp
available and the other one networking.

On Tue, 4 Apr 2017, 04:08 Daniel Peebles, <notifications@github.com> wrote:

> Any idea why they're broken? Does upstream know?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/24609#issuecomment-291381648>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAAMsKXwA6HJqfimSvE5ttHmQn9HWyq_ks5rsbRCgaJpZM4MyL88>
> .
>
