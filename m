From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken master
Date: Fri, 17 Apr 2020 16:07:29 +0000
Message-ID: <85417.rc410322543@nixpkgs.nixlore.dev>
In-Reply-To: <85417.rc409988733@nixpkgs.nixlore.dev>
References: <85417@nixpkgs.nixlore.dev> <85417.rc409988733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85417#discussion_r410322543
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
> @@ -93,5 +93,6 @@ buildPythonPackage rec {
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ drewkett marsam ];
>      platforms = platforms.unix;
> +    broken = true;

I usually look whether something is broken by editing these urls:
https://hydra.nixos.org/jobset/nixos/release-20.03/jobs-tab?filter=scrapy
https://hydra.nixos.org/jobset/nixpkgs/trunk/jobs-tab?filter=scrapy
