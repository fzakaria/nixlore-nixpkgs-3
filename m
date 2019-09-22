From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: remove local-fs.target, which was accidentially added to systemd 243
Date: Sun, 22 Sep 2019 17:23:27 +0000
Message-ID: <69253.c533900536@nixpkgs.nixlore.dev>
In-Reply-To: <69253@nixpkgs.nixlore.dev>
References: <69253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69253#issuecomment-533900536
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am against this since maintaining a bazillion patch files is no fun. If
this is desireable please remove me from the maintainer list.

On Sun, 22 Sep 2019, 17:22 Florian Klink, <notifications@github.com> wrote:

> This needs to be cherry-picked to 19.09 too, as we now assume
> local-fs.target is back into sysinit.target.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/69253?email_source=notifications&email_token=AAE365BDM6ZPVJ4ICCALSRDQK6ESZA5CNFSM4IZDGWCKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOD7JIPPA#issuecomment-533891004>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAE365BWOI3X2NX7GEE2GRDQK6ESZANCNFSM4IZDGWCA>
> .
>
