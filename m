From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual: document the canonical files in `/nix-support`
Date: Tue, 15 Dec 2020 13:52:28 +0000
Message-ID: <46141.c745299220@nixpkgs.nixlore.dev>
In-Reply-To: <46141@nixpkgs.nixlore.dev>
References: <46141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46141#issuecomment-745299220
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure how viable it is to move any of the much-used ones to eval
time. Probably not very, because a lot of things depend on them.

On Mon, Nov 23, 2020 at 9:54 AM Li <notifications@github.com> wrote:

> The question was too vague. By nix's DB was meant two things; Nix's
> database (first degree of understanding, but unlikely since that is a very
> core part of nix), and the nix attributes which surround the derivation.
> Essentially, the question really should be, why isn't this data available
> at eval-time? It seems more useful there. So perhaps a better alternative
> is to move them to passthru attribute?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/46141#issuecomment-732020393>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZWYS7DG3KC4CG7H3YDSRIPNVANCNFSM4FTSRD2Q>
> .
>
