From: "hawkowl" <hawkowl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.33.6 -> 0.33.8
Date: Thu, 01 Nov 2018 21:18:06 +0000
Message-ID: <49604.c435190675@nixpkgs.nixlore.dev>
In-Reply-To: <49604@nixpkgs.nixlore.dev>
References: <49604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49604#issuecomment-435190675
X-GitHub-Login: hawkowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's correct, we use psutil's functionality for it now.

On Fri., 2 Nov. 2018, 08:09 Benjamin Saunders <notifications@github.com
wrote:

> Wasn't the affinity dependency removed entirely? IIRC word from @hawkowl
> <https://github.com/hawkowl> was that its functionality was subsumed into
> some othe rpackage, and it's long-unmaintained.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/49604#issuecomment-435188080>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/ADJ2XAFaxuHXH5651WbotP1nJNfD7-hHks5uq2L0gaJpZM4YHeQS>
> .
>
