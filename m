From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfkickers: init at 3.1
Date: Tue, 13 Jun 2017 05:23:01 +0000
Message-ID: <26539.rc121584385@nixpkgs.nixlore.dev>
In-Reply-To: <26539.patch.ab9d2443488a@nixpkgs.nixlore.dev>
References: <26539@nixpkgs.nixlore.dev> <26539.patch.ab9d2443488a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26539#discussion_r121584385
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfkickers/default.nix b/pkgs/development/tools/misc/elfkickers/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchurl {
> +    url = "http://www.muppetlabs.com/~breadbox/pub/software/ELFkickers-${version}.tar.gz";
> +    sha256 = "0n0sypjrdm3ramv0sby4sdh3i3j9d0ihadr951wa08ypdnq3yrkd";
> +  };
> +
> +  makeFlags = [ "CC=cc prefix=$(out)" ];
> +
> +  enableParallelBuildingg = true;

Typo
