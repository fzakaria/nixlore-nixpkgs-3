From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libertinus: 6.6 -> 6.8
Date: Thu, 16 May 2019 09:53:35 +0000
Message-ID: <61556.c493001101@nixpkgs.nixlore.dev>
In-Reply-To: <61556@nixpkgs.nixlore.dev>
References: <61556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61556#issuecomment-493001101
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 16 May 2019 01:58:02 -0700, Renaud <notifications@github.com> wrote:
> c0bw3b commented on this pull request.
>
>
>
> >  in fetchFromGitHub rec {
>    name = "libertinus-${version}";
>
> -  owner  = "khaledhosny";
> +  owner  = "libertinus-fonts";
>
> ```suggestion
>   owner  = "alif-type";
> ```
Whoops, thanks!

Hopefully it doesn't change again... ;)

>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/61556#pullrequestreview-238261610Non-text part: text/html
