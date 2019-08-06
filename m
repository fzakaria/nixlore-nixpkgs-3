From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elpi: 1.4.1 -> 1.6.0, and coq-elpi
Date: Tue, 06 Aug 2019 09:59:26 +0000
Message-ID: <66183.rc310980882@nixpkgs.nixlore.dev>
In-Reply-To: <66183.patch.0f65cc585095@nixpkgs.nixlore.dev>
References: <66183@nixpkgs.nixlore.dev> <66183.patch.0f65cc585095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66183#discussion_r310980882
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -18,6 +18,7 @@ let
>        CoLoR = callPackage ../development/coq-modules/CoLoR {};
>        coq-ext-lib = callPackage ../development/coq-modules/coq-ext-lib {};
>        coq-extensible-records = callPackage ../development/coq-modules/coq-extensible-records {};
> +      coq-elpi = callPackage ../development/coq-modules/coq-elpi {};

This list is supposed to be sorted alphabetically. Thanks.
