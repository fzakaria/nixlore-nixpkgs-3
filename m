From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: add a binary wheel release for Darwin
Date: Thu, 15 Mar 2018 02:26:23 +0000
Message-ID: <37044.c373239451@nixpkgs.nixlore.dev>
In-Reply-To: <37044@nixpkgs.nixlore.dev>
References: <37044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373239451
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't but there is not much risk. Do it anyway is say! :)

On Mar 14, 2018 10:16 PM, "Luke Adams" <notifications@github.com> wrote:

> @abbradar <https://github.com/abbradar> python36 builds but errors in
> Keras due to lack of absl (nixpkgs: pythonPackages.absl-py)
> <https://gist.github.com/lukeadams/02675dac3c8d109ccd1ad06f3f805898>
>
> python27 build fails with this error
> <https://gist.github.com/lukeadams/4d011e0a944b6ee212b4782745819b6e>
> Looks like pythonPackages.enum-compat in nixpkgs would solve it (Or just
> adding python27Packages.enum34 on python2.x only)
>
> I'll have more time to test tomorrow
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373237807>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAErrFWEipdGtcQaaBDwHXaTN9dRjW8Qks5tec7jgaJpZM4SrXgr>
> .
>
