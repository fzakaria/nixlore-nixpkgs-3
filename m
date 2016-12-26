From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ddclient: Make it work.
Date: Mon, 26 Dec 2016 23:17:39 +0000
Message-ID: <21417.c269248265@nixpkgs.nixlore.dev>
In-Reply-To: <21417@nixpkgs.nixlore.dev>
References: <21417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21417#issuecomment-269248265
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use it with an alternate, but compatible dynamic DNS service. I'm not
against a defsult, but do like forcing it to be explicit for a user;
perhaps fix documentation instead?

I think the point behind the comparison was to detect if someone (like me)
wanted to place a full config file somewhere instead of using the options.
This keeps any secrets out of the Nix store. Will this change that?

Obviously the right answer is to fix the secrets management fire Nix, but
that's been an issue for years.

On Mon, Dec 26, 2016, 16:02 Svein Ove Aas <notifications@github.com> wrote:

> Well, according to the documentation, the default value
> <https://sourceforge.net/p/ddclient/wiki/usage/> for server (presuming
> none is set) is members.dyndns.org. I simply copied that. At the moment
> ddclient simply doesn't work at all unless you manually set the server, so
> I fail to see how this isn't an improvement.
>
> As for the path, /etc/ddclient.conf does not compare equal to
> "/etc/ddclient.conf".
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/21417#issuecomment-269241587>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAK5DF3ipMx4YG3ufP3XHwUlWumOjjtTks5rMCtRgaJpZM4LVepR>
> .
>
