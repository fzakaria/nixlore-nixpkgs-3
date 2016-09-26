From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] nixos-doc: add reviewing contributions chapter
Date: Mon, 26 Sep 2016 21:36:17 +0000
Message-ID: <18972.rc80579102@nixpkgs.nixlore.dev>
In-Reply-To: <18972.patch.7ad26bdc6e52@nixpkgs.nixlore.dev>
References: <18972@nixpkgs.nixlore.dev> <18972.patch.7ad26bdc6e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18972#discussion_r80579102
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -15,5 +15,9 @@
>  - [ ] Tested execution of all binary files (usually in `./result/bin/`)
>  - [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
>  
> +###### Reviewing this pull-request
> +
> +See the nixpkgs manual for more details on how to [Review contributions](http://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/download-by-type/doc/manual#chap-reviewing-contributions).
> +

I'm not sure about putting this in the PR template. It is already pretty noisy. I think linking in in CONTRIBUTING.md is enough. If people don't know about it they can be pointed there by people who do.
