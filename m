From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: helpers/content.go: call rst2html directly to render content
Date: Fri, 12 Oct 2018 09:46:58 +0000
Message-ID: <47600.rc224730864@nixpkgs.nixlore.dev>
In-Reply-To: <47600.patch.d4f88f1d0c8b@nixpkgs.nixlore.dev>
References: <47600@nixpkgs.nixlore.dev> <47600.patch.d4f88f1d0c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47600#discussion_r224730864
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/default.nix b/pkgs/applications/misc/hugo/default.nix
> @@ -12,6 +12,9 @@ buildGoPackage rec {
>      rev    = "v${version}";
>      sha256 = "0n27vyg66jfx4lwswsmdlybly8c9gy5rk7yhy7wzs3rwzlqv1jzj";
>    };
> +  patches = [
> +    ./010-call-rst2html-directly.patch

Ok. Now this can fetched from the upstream repository.
