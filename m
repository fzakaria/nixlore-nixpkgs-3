From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bleachbit: 2.0 -> 2.2
Date: Sat, 23 Mar 2019 04:36:56 +0000
Message-ID: <58152.c475838683@nixpkgs.nixlore.dev>
In-Reply-To: <58152@nixpkgs.nixlore.dev>
References: <58152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58152#issuecomment-475838683
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 22 Mar 2019 19:08:20 -0700, worldofpeace <notifications@github.com> wrote:
> worldofpeace commented on this pull request.
>
>
>
> >    };
>
> +  nativeBuildInputs = [ gettext ];
>    buildInputs = [  pythonPackages.wrapPython ];
>
> ```suggestion
> ```
>
> Unneeded as it's done in `mk-python-derivation.nix`.

Hmm, curious.  If I remove it the build fails trying to run `msgfmt`.
Or does it work for you w/o the `gettext` input?

>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/58152#pullrequestreview-218021724Non-text part: text/html
