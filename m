From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Wed, 25 Apr 2018 23:36:27 +0000
Message-ID: <39464.rc184235797@nixpkgs.nixlore.dev>
In-Reply-To: <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184235797
X-GitHub-Login: Ekleog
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

Needs documentation in nixpkgs manual §3.5
