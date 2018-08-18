From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add licenses
Date: Sat, 18 Aug 2018 20:54:46 +0000
Message-ID: <45282.rc211085577@nixpkgs.nixlore.dev>
In-Reply-To: <45282.rc211084863@nixpkgs.nixlore.dev>
References: <45282@nixpkgs.nixlore.dev> <45282.rc211084863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45282#discussion_r211085577
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -152,6 +152,7 @@ let
>      meta = {
>        homepage = https://www.perl.org/;
>        description = "The standard implementation of the Perl 5 programmming language";
> +      license = licenses.gpl1;

To clarify, I'd be happy to leave it as is, too, I just wanted to mention this as a potential consideration, not a blocker.
