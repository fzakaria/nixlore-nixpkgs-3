From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: warn on missing xml:id
Date: Thu, 07 Feb 2019 16:41:12 +0000
Message-ID: <55396.c461503695@nixpkgs.nixlore.dev>
In-Reply-To: <55396@nixpkgs.nixlore.dev>
References: <55396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55396#issuecomment-461503695
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sense. Let’s do it as is.

Sent from my iPhone

> On Feb 7, 2019, at 10:43, Guillaume Maudoux <notifications@github.com> wrote:
>
> @layus commented on this pull request.
>
> In nixos/doc/manual/default.nix:
>
> > @@ -265,6 +265,7 @@ in rec {
>        xsltproc \
>          ${manualXsltprocOptions} \
>          --stringparam target.database.document "${olinkDB}/olinkdb.xml" \
> +        --stringparam id.warnings "1" \
> Well, this seems to only impact HTML documents. But adding it to the global options may be better if someone only tests it with some other version without generating the HTML. Not too sure really. What do you think ?
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub, or mute the thread.
