From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Sun, 24 May 2020 23:25:05 +0000
Message-ID: <83630.c633315574@nixpkgs.nixlore.dev>
In-Reply-To: <83630@nixpkgs.nixlore.dev>
References: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-633315574
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d go for `staging`

On Thu, May 21, 2020 at 1:20 AM Lily Ballard <notifications@github.com>
wrote:

> Given that darwin.cctools now depends on this, which means all of stdenv
> does, do I need to point this at staging? FWIW darwin.cctools just uses
> installManPage which this PR doesn't touch.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-631788059>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZSCHJNC32Q6HJJLBXLRSRQTHANCNFSM4LVXXWFQ>
> .
>
