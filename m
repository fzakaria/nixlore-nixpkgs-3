From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add licenses
Date: Sat, 18 Aug 2018 20:30:22 +0000
Message-ID: <45282.rc211085234@nixpkgs.nixlore.dev>
In-Reply-To: <45282.rc211084863@nixpkgs.nixlore.dev>
References: <45282@nixpkgs.nixlore.dev> <45282.rc211084863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45282#discussion_r211085234
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -152,6 +152,7 @@ let
>      meta = {
>        homepage = https://www.perl.org/;
>        description = "The standard implementation of the Perl 5 programmming language";
> +      license = licenses.gpl1;

Should I make it just make it `[ gpl1Plus artistic1 ]`? (Perl 6 would be `artistic2`?)
