From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: 3.5.9 -> 4.0
Date: Tue, 27 Dec 2016 00:27:21 +0000
Message-ID: <21430.c269251505@nixpkgs.nixlore.dev>
In-Reply-To: <21430@nixpkgs.nixlore.dev>
References: <21430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21430#issuecomment-269251505
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alexey Shmalko <notifications@github.com> writes:

> awesome-3.4, awesome-3.5 and awesome-4.0 are not compatible, which
> means people must adapt their configs to the new version. That's why
> keeping 3.5 is reasonable.

Sounds good.
>
> As for 3.4, there still might be users who haven't migrated to 3.5.
> (Though, I don't know any usage statistics.)

I think we should probably drop 3.4, but am not a user. I suspect it is
old enough to not be receiving patches or updates, and users should be
updating anyway.
>
> As for naming, I've just followed the pattern—I'm fine with renaming
> it to `awesome-4_0` if you like that.

Makes sense, but if the answer was "just in case people want the old
ones", I'd recommend renaming to just "awesome". Since the versions are
very incompatible, we can/should keep one around for at least a bit I
guess.

>
> --
> You are receiving this because you commented.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/21430#issuecomment-269249199
