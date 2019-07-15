From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: 0.8.0 -> 0.9.0
Date: Mon, 15 Jul 2019 06:54:09 +0000
Message-ID: <64773.rc303303048@nixpkgs.nixlore.dev>
In-Reply-To: <64773.rc303301950@nixpkgs.nixlore.dev>
References: <64773@nixpkgs.nixlore.dev> <64773.rc303301950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64773#discussion_r303303048
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/exa/default.nix b/pkgs/tools/misc/exa/default.nix
> @@ -52,6 +52,6 @@ buildRustPackage rec {
>      '';
>      homepage = https://the.exa.website;
>      license = licenses.mit;
> -    maintainers = [ maintainers.ehegnes ];
> +    maintainers = [ maintainers.ehegnes maintainers.lilyball ];

Yeah, I mean I get that GitHub probably doesn't want to expose a history-editing feature, but still, even ignoring Nixpkgs's commit guidelines I prefer to curate my history.

I hate squash merges. History is important.
