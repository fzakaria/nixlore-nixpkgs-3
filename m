From: "joncojonathan" <joncojonathan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android-Studio cannot GPG sign
Date: Fri, 03 May 2019 07:31:07 +0000
Message-ID: <60433.c488984780@nixpkgs.nixlore.dev>
In-Reply-To: <60433@nixpkgs.nixlore.dev>
References: <60433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60433#issuecomment-488984780
X-GitHub-Login: joncojonathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip. I started to look at the differences but didn't get
very far. I might look at supplying a patch.

On Thu, 2 May 2019, 22:28 Tad Fisher, <notifications@github.com> wrote:

> Android Studio runs in an FHS environment, and IDEA doesn't. The
> derivation needs gpg in its inputs in order to run it within the FHS env.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/60433#issuecomment-488838629>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ACXCXNQAG5XJTLXDL2AAUDLPTNMG7ANCNFSM4HJF53TA>
> .
>
