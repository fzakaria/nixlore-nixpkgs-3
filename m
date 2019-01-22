From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: unbreak w/musl via upstream commits
Date: Tue, 22 Jan 2019 19:40:34 +0000
Message-ID: <54464.c456535180@nixpkgs.nixlore.dev>
In-Reply-To: <54464@nixpkgs.nixlore.dev>
References: <54464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54464#issuecomment-456535180
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I was trying to submit what I thought would get accepted/fixed
first... to unbreak my things xD.

(and with reproducible and simple example of breakage/fixing)

One would hope with that many changes/fixes they'll cut a new release
soon? Wishful thinking, of course, gah.

If it wasn't so rebuild-costly I'd in fact suggest we follow it closely,
after vetting them and such.

Hmm, anyone know /offhand/ how other distributions handle this? O:)

On Tue, 22 Jan 2019 19:27:53 +0000 (UTC), Vladimír Čunát <notifications@github.com> wrote:
> I just hope we won't need many iterations to make binutils usable.  Otherwise I can't really see why switching _the default_ version.  Have you considered taking the whole 2.31 maintenance branch [they have in git](https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;a=shortlog;h=refs/heads/binutils-2_31-branch)?
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/54464#issuecomment-456530659Non-text part: text/html
