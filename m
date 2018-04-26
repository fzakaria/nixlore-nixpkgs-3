From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 12:30:05 +0000
Message-ID: <39464.rc184370452@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184235797@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184235797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184370452
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -36,6 +36,9 @@ rec {
>      , depsTargetTarget            ? [] #  1 ->  1
>      , depsTargetTargetPropagated  ? [] #  1 ->  1
>  
> +    , checkInputs                 ? []
> +    , installCheckInputs          ? []
> +

Ok. Will do.
