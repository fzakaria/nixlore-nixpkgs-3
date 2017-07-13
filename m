From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup misc cleanups
Date: Thu, 13 Jul 2017 18:37:16 +0000
Message-ID: <27336.rc127297210@nixpkgs.nixlore.dev>
In-Reply-To: <27336.rc127296875@nixpkgs.nixlore.dev>
References: <27336@nixpkgs.nixlore.dev> <27336.rc127296875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27336#discussion_r127297210
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -422,50 +421,55 @@ fi
>  
>  
>  substitute() {
> -    local input="$1"
> -    local output="$2"
> +    local input=$1
> +    local output=$2

I could leave as is, but I figured given it didn't matter I should pick one and be consistent. I could normalize the other way if you like.
