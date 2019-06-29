From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: apply systemd-stable 242 backports
Date: Sat, 29 Jun 2019 13:37:45 +0000
Message-ID: <63784.c506957634@nixpkgs.nixlore.dev>
In-Reply-To: <63784@nixpkgs.nixlore.dev>
References: <63784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63784#issuecomment-506957634
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past we just did a new branch with the date of the newest
commit/change.

On Sat, 29 Jun 2019, 15:36 Florian Klink, <notifications@github.com> wrote:

> With NixOS/systemd#29 <https://github.com/NixOS/systemd/pull/29>, updated
> rev to point to nixos-v${version} again.
>
> I'm however not sure anymore if these should point to branch names (which
> change over time and, by that, make it hard to build again in the future),
> or tags (we'd then have to invent our own versioning scheme of backports),
> or just referencing commit ids.
>
> Personally, I'd favour to point to commit ids, but don't want to start
> bikeshedding here.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/63784?email_source=notifications&email_token=AAE365A2R6SM3ZEV5QZZ5UTP45QNHA5CNFSM4H3MHM4KYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGODY3Y5ZA#issuecomment-506957540>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAE365FMSFDU2XTICQVWOA3P45QNHANCNFSM4H3MHM4A>
> .
>
