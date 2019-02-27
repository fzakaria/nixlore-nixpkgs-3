From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.hub: 2.9.0 -> 2.10.0
Date: Wed, 27 Feb 2019 21:38:45 +0000
Message-ID: <56478.c468041190@nixpkgs.nixlore.dev>
In-Reply-To: <56478@nixpkgs.nixlore.dev>
References: <56478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56478#issuecomment-468041190
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good call, sorry I missed those changes when submitting this.

Pushed, mostly contain the changes you mention actually! :)

On Wed, 27 Feb 2019 13:29:15 -0800, worldofpeace <notifications@github.com> wrote:
> worldofpeace commented on this pull request.
>
>
>
> > @@ -13,7 +13,7 @@ buildGoPackage rec {
>      owner = "github";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "0yxpr606xx23l8823hjqj16cvjjrwb28c7z08ml1pkfvaf7w4n81";
> +    sha256 = "1vvrc3k81jm9c664g0j9666i7ypn7n7jfyj4gxcybq3sg2d4di27";
>    };
>
>    nativeBuildInputs = [ groff ronn utillinux glibcLocales ];
>
> ```suggestion
>   nativeBuildInputs = [ groff ronn utillinux ];
> ```
>
> Don't think we need it anymore.
> Also need to remove the `LC_ALL=en_US.utf-8` bit below and use C.UTF-8
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/56478#pullrequestreview-208775824Non-text part: text/html
