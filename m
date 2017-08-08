From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix makewrapper unsupported args
Date: Tue, 08 Aug 2017 20:03:40 +0000
Message-ID: <25185.c321065916@nixpkgs.nixlore.dev>
In-Reply-To: <25185@nixpkgs.nixlore.dev>
References: <25185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25185#issuecomment-321065916
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like preexisting brokenness in nix-prefetch-scripts.  I can make
a pr to fix it tonight.

On Aug 8, 2017 12:16 PM, "John Ericson" <notifications@github.com> wrote:

> While we're at it, if someone could use use case with --suffix-contents |
> --prefix-contents) alternatives, per https://github.com/NixOS/
> nixpkgs/pull/25185/files#r129576600?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/25185#issuecomment-321054485>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AA-FckAFay0fxnA6n3kfL8We81C_-ja_ks5sWLQXgaJpZM4NGaZN>
> .
>
