From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Tue, 08 Oct 2019 00:44:35 +0000
Message-ID: <68135.c539264312@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-539264312
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sgtm - should have tested it after I added the comment, not before.

On Mon, Oct 7, 2019, 17:32 Roman Volosatovs <notifications@github.com>
wrote:

> *@rvolosatovs* commented on this pull request.
> ------------------------------
>
> In pkgs/development/tools/conftest/default.nix
> <https://github.com/NixOS/nixpkgs/pull/68135#discussion_r332293442>:
>
> > +  // Something subtle in the go sum db is causing every download to
> +  // get a new sum (and thus breaking the hash). This disables the
> +  // fetching of the sum from the go sum database.
>
> @c00w <https://github.com/c00w> fixed-up this issue and some formatting
> in your commit. See 1e2ee2a
> <https://github.com/NixOS/nixpkgs/commit/1e2ee2a9554e4fd545366c8e2ae29393dd20027d>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/68135?email_source=notifications&email_token=AADWWN4QAZA2B4Q6FSMU6XLQNPIJZA5CNFSM4IT4OFE2YY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOCHFHMQI#discussion_r332293442>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWWN47LNEY2B3VHQDNYATQNPIJZANCNFSM4IT4OFEQ>
> .
>
