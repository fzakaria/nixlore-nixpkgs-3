From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken master
Date: Fri, 17 Apr 2020 10:27:28 +0000
Message-ID: <85417.rc410135462@nixpkgs.nixlore.dev>
In-Reply-To: <85417.rc409988733@nixpkgs.nixlore.dev>
References: <85417@nixpkgs.nixlore.dev> <85417.rc409988733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85417#discussion_r410135462
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
> @@ -93,5 +93,6 @@ buildPythonPackage rec {
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ drewkett marsam ];
>      platforms = platforms.unix;
> +    broken = true;

Is it broken on release-20.03 though?
