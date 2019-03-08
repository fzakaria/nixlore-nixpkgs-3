From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-vendor: 0.1.13 -> 0.1.23
Date: Fri, 08 Mar 2019 20:53:46 +0000
Message-ID: <57017.c471072879@nixpkgs.nixlore.dev>
In-Reply-To: <57017@nixpkgs.nixlore.dev>
References: <57017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57017#issuecomment-471072879
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 08 Mar 2019 12:06:09 -0800, Andreas Rammhold <notifications@github.com> wrote:
> @dtzWill how did you test it? I had to run `--check` on the `cargoDeps` attribute to actually re-run the whole cargo-vendor thing.

Yep, with `--check` using the command for `parity` you posted.

I also used it in packaging up a newer (git) version of `fractal` \o/
which was what led me to discovering this PR :).

Let's see what behavior this has for other folks, maybe?

>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/57017#issuecomment-471059453Non-text part: text/html
