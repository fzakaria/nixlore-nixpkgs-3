From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: build with system llvm and jemalloc
Date: Thu, 01 Nov 2018 01:15:15 +0000
Message-ID: <49557.c434898778@nixpkgs.nixlore.dev>
In-Reply-To: <49557@nixpkgs.nixlore.dev>
References: <49557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49557#issuecomment-434898778
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No clue offhand, does `git blame` (or similar) give any explanation?

On Wed, 31 Oct 2018 18:04:32 -0700, Jörg Thalheim <notifications@github.com> wrote:
> Mic92 commented on this pull request.
>
>
>
> > @@ -29,7 +29,7 @@ in rec {
>        ./patches/disable-test-inherit-env.patch
>      ];
>
> -    forceBundledLLVM = true;
> +    withBundledLLVM = false;
>
> @LnL7 @dtzWill anyone who does remember why we switched away from this option? I thing this option was true at some point.
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/49557#pullrequestreview-170526432Non-text part: text/html
