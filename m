From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: 2.6.149990.1216 -> 2.7.162522.0121
Date: Thu, 31 Jan 2019 22:32:21 +0000
Message-ID: <54969.c459532306@nixpkgs.nixlore.dev>
In-Reply-To: <54969@nixpkgs.nixlore.dev>
References: <54969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54969#issuecomment-459532306
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, I used it for a meeting earlier today!

Does zoom-us from the same tree but without the update also crash?

My best/only guess is that it's the classic Qt-version mixup,
but if so I'd expect crashing regardless of version of zoom-us...

Does that explain what you're seeing? *hopeful face*

On Thu, 31 Jan 2019 13:45:17 -0800, Danylo Hlynskyi <notifications@github.com> wrote:
> @dtzWill I get this:
> ```
> [nix-shell:~/.cache/nix-review/pr-54969]$ zoom-us
> zoom started.
> Segmentation fault
> ```
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/54969#issuecomment-459517978Non-text part: text/html
