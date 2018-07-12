From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace search.cpan.org with metacpan.org
Date: Thu, 12 Jul 2018 02:47:30 +0000
Message-ID: <43315.rc201894873@nixpkgs.nixlore.dev>
In-Reply-To: <43315.patch.220618ef9ce6@nixpkgs.nixlore.dev>
References: <43315@nixpkgs.nixlore.dev> <43315.patch.220618ef9ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43315#discussion_r201894873
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
> @@ -20,6 +20,8 @@ perl.stdenv.mkDerivation (
>      # authors to skip certain tests (or include certain tests) when
>      # the results are not being monitored by a human being."
>      AUTOMATED_TESTING = true;
> +

I happened to try testing a package that only had that one meta attribute.
