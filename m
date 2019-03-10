From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fromXML builtin?
Date: Sun, 10 Mar 2019 13:57:11 +0000
Message-ID: <57239.c471308485@nixpkgs.nixlore.dev>
In-Reply-To: <57239@nixpkgs.nixlore.dev>
References: <57239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57239#issuecomment-471308485
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understood. I guess a recurring script preprocessing static package days
will do for now.
Plus it might provide more guarantees with versions compatibility by
pinning and avoid unexpected/unreproducible results.

Thanks for your guidance

Le dim. 10 mars 2019 à 14:49, Vladimír Čunát <notifications@github.com> a
écrit :

> Importing from a derivation is... at least a non-standard thing ATM that
> we don't commonly allow in the NixPkgs repo. I don't really know any
> details about it. The main fundamental problem is that you need to "build"
> (or at least download) already during evaluation, which is quite disruptive.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/57239#issuecomment-471307830>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAZfgvUauY7HtCzEKTr9wF6zoDZLB-Nsks5vVQ1PgaJpZM4bnM-j>
> .
>
