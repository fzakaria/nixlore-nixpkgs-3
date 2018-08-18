From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add licenses
Date: Sat, 18 Aug 2018 20:07:07 +0000
Message-ID: <45282.rc211084863@nixpkgs.nixlore.dev>
In-Reply-To: <45282.patch.2521f7cbdc27@nixpkgs.nixlore.dev>
References: <45282@nixpkgs.nixlore.dev> <45282.patch.2521f7cbdc27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45282#discussion_r211084863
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

Per https://dev.perl.org/licenses/ you can choose gpl v1 or any later version. It is really gpl + clarifications by the author, however, so maybe consider using the Artistic License which makes those clarifications explicit.
