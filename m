From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joblib: Fix tests in python3.5
Date: Fri, 03 Feb 2017 15:51:54 +0000
Message-ID: <22402.c277283665@nixpkgs.nixlore.dev>
In-Reply-To: <22402@nixpkgs.nixlore.dev>
References: <22402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22402#issuecomment-277283665
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, not worth spending time on. Looks good this way. Can't merge from
phone it seems but will merge soon.

On Feb 3, 2017 16:28, "teh" <notifications@github.com> wrote:

> @FRidh <https://github.com/FRidh> thanks - I added a comment. I tried 20
> different variants of NOSE_EXCLUDE without success, including an export,
> and an explicit run as below:
>
>       NOSE_EXCLUDE=test_parallel_with_interactively_defined_functions,test_nested_parallel_warnings nosetests
>
> which fails for different reasons. I'm not sure it's worth spending a lot
> of time on this, these kind of tests often start working again a few
> releases down the line.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/22402#issuecomment-277276514>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/ACB876nNTmnNklvVnNDB_gWoSe-GhQEqks5rY0eCgaJpZM4L2UMV>
> .
>
