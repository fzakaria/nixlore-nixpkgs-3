From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fwupd: 1.2.1 -> 1.2.3
Date: Sat, 05 Jan 2019 02:18:14 +0000
Message-ID: <53425.c451619896@nixpkgs.nixlore.dev>
In-Reply-To: <53425@nixpkgs.nixlore.dev>
References: <53425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53425#issuecomment-451619896
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think they from the wrapped binaries,
so maybe your grep invocation wasn't checking 'hidden' files?

On Fri, 04 Jan 2019 16:06:42 -0800, Jan Tojnar <notifications@github.com> wrote:
> jtojnar commented on this pull request.
>
>
>
> >    };
>
> -  outputs = [ "out" "lib" "dev" "devdoc" "man" "installedTests" ];
> +  outputs = [ "out" "dev" "devdoc" "man" "installedTests" ];
>
> Weird, I am getting the circular dependency but cannot `grep` the `lib` references in the `out`
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/53425#pullrequestreview-189569772Non-text part: text/html
