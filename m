From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: disable default go module proxy
Date: Wed, 16 Oct 2019 22:25:08 +0000
Message-ID: <71049.c542916525@nixpkgs.nixlore.dev>
In-Reply-To: <71049@nixpkgs.nixlore.dev>
References: <71049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71049#issuecomment-542916525
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deleting the sum paths sounds good to me. Thanks for cleaning this up :D

On Tue, Oct 15, 2019, 22:33 Mario Rodas <notifications@github.com> wrote:

> The modSha256sum has not changed for gcsfuse, jx or pet. Are you sure this
> is needed?
>
> @c00w <https://github.com/c00w> is right, modSha256 changed but the old
> hash is available locally so it doesn't build it.
>
> If you agree with this change, I can update the hash of all the
> derivations affected.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/71049?email_source=notifications&email_token=AADWWN25JKJDL3KPOGXJCSTQOZ4ORA5CNFSM4JAD7HA2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEBK2H5A#issuecomment-542483444>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADWWNYQV6IWMCGI2PGPZ63QOZ4ORANCNFSM4JAD7HAQ>
> .
>
