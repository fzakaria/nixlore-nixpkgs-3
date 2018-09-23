From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: doc: implement related packages in the manual (again)
Date: Sun, 23 Sep 2018 14:09:51 +0000
Message-ID: <33898.c423819344@nixpkgs.nixlore.dev>
In-Reply-To: <33898@nixpkgs.nixlore.dev>
References: <33898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33898#issuecomment-423819344
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aah good to know. I'll see if I can sink in some boring time.

On Sun, Sep 23, 2018, 15:47 Jan Malakhovski <notifications@github.com>
wrote:

> > I only get "related packages" for only 2 options in the entire manpage.
> Namely `tmux` and `xen`. Is this expected behaviour?
>
> Well, if somebody else (i.e. not me) would add more of those we would have
> more of them. Duh.
>
> Meanwhile, I plan to add some more of those automatically by adding
> `relatedPackages` to things that are `types.package`. Having all real
> services have `.package` of `types.package` type seems like a good idea to
> me, but that requires a bunch of tiresome manual work I don't like doing.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/33898#issuecomment-423817772>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAmWo9-K-XRpv39T0dxlfDNF_4tIYBRoks5ud5DsgaJpZM4ReUY2>
> .
>
