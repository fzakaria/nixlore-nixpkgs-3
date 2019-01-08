From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] readline8,bash5: init
Date: Tue, 08 Jan 2019 14:33:24 +0000
Message-ID: <53628.c452318989@nixpkgs.nixlore.dev>
In-Reply-To: <53628@nixpkgs.nixlore.dev>
References: <53628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53628#issuecomment-452318989
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to try it without certifying it doesn't break things ;).

I imagine it's relatively safe?

Certainly not a change to be made lightly, IMO.

Behavioral differences that are subtle might break things
not immediately apparent, for example this in the announcement:

> There are a number of changes to the
> expansion of $@ and $* in various contexts where word splitting is not
> performed to conform to a Posix standard interpretation, and additional
> changes to resolve corner cases for Posix conformance.

On Tue, 08 Jan 2019 09:10:16 +0000 (UTC), Jörg Thalheim <notifications@github.com> wrote:
> Why not upgrading our own bash version instead?
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/53628#issuecomment-452225799Non-text part: text/html
