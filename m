From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Sat, 04 Apr 2020 07:42:22 +0000
Message-ID: <83770.c608991027@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-608991027
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error comes up when starting the database, not when starting psql.

On 3/04/2020 7:29 pm, Danylo Hlynskyi wrote:
>
> @CMCDragonkai <https://github.com/CMCDragonkai> it's impossible to
> have both, because this directory (|/tmp| or |/run/postgresql|) is
> compile-time option when building |psql|. When user runs |psql|, how
> do we know, is he going to connect to local NixOS service, or local
> |pg_ctl| instance?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-608303207>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAE4OHMQCMR73QVBUS5C6QLRKWNAJANCNFSM4LWRD6FA>.
>
