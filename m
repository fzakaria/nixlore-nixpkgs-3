From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: export generic builder
Date: Wed, 20 Mar 2019 23:36:58 +0000
Message-ID: <55636.c475068900@nixpkgs.nixlore.dev>
In-Reply-To: <55636@nixpkgs.nixlore.dev>
References: <55636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55636#issuecomment-475068900
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It translates down to rubyVersion, but I myself as a user would like to use
the same format as in `.ruby-version` — that's why. :)

On Thu., 21 Mar. 2019, 6:57 am Alyssa Ross, <notifications@github.com>
wrote:

> > Inlining the patches, which happens from 7297606ff7b to b7b4c44177e,
> makes the cache fail. Is that supposed to be that way? I don't entirely
> know why or should it be that way.
>
> Possibly related; not sure -- why change from using rubyVersion to
> versionNrs and versionStr?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/55636#issuecomment-475060751>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAOWi9OtyP-7jOT-AbZskQ8Mrirvmkhtks5vYrzxgaJpZM4a2Qj7>
> .
>
