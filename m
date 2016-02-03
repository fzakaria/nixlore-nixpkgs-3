From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttable: update from 0.7.2 to 0.8.1
Date: Wed, 03 Feb 2016 06:49:05 +0000
Message-ID: <12732.c179046839@nixpkgs.nixlore.dev>
In-Reply-To: <12732@nixpkgs.nixlore.dev>
References: <12732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12732#issuecomment-179046839
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

${HERE} is inside nix store which is readonly

On Mon, Feb 1, 2016, 16:37 Данило Глинський (Danylo Hlynskyi) <
notifications@github.com> wrote:

> @matejc https://github.com/matejc that was the case with previous
> version of lighttable expression. As now the light script is used instead
> of wrapper, we can use it's feature to set link
>
> extract from
> https://github.com/LightTable/LightTable/blob/master/deploy/platform/linux/light
>
> ln -snf "${folder}/${LIBUDEV_1}" "${HERE}/${LIBUDEV_0}"
>
> but that's a very minor complain, current solution works nice
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/12732#issuecomment-178027381.
