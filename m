From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rust build-support: fixing a compilation error in some crates
Date: Fri, 16 Nov 2018 17:12:54 +0000
Message-ID: <50452.c439462155@nixpkgs.nixlore.dev>
In-Reply-To: <50452@nixpkgs.nixlore.dev>
References: <50452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50452#issuecomment-439462155
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I'm not against it and don't know much about rust building,
so don't really have an opinion either way :).
Just noticed and was curious (and to confirm / be clear about such a
reason, whatever it may be).

On Fri, 16 Nov 2018 09:02:53 -0800, Pierre-Etienne Meunier <notifications@github.com> wrote:
> P-E-Meunier commented on this pull request.
>
>
>
> > @@ -71,6 +71,8 @@ in ''
>    export CARGO_PKG_VERSION_MAJOR=${builtins.elemAt version 0}
>    export CARGO_PKG_VERSION_MINOR=${builtins.elemAt version 1}
>    export CARGO_PKG_VERSION_PATCH=${builtins.elemAt version 2}
> +  export NUM_JOBS=1
>
> I don't know, it's still in the docs. I was just trying to include as many environment variables from the docs as possible.
>
> --
> You are receiving this because you commented.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/50452#discussion_r234278453Non-text part: text/html
