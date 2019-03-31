From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yubico-pam: init, nixos integration
Date: Sun, 31 Mar 2019 17:05:26 +0000
Message-ID: <58603.c478359400@nixpkgs.nixlore.dev>
In-Reply-To: <58603@nixpkgs.nixlore.dev>
References: <58603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58603#issuecomment-478359400
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, combined into respective commits, pushed!

On Sat, 30 Mar 2019 19:46:10 -0700, Ryan Mulligan <notifications@github.com> wrote:
> ryantm requested changes on this pull request.
>
>
>
> > @@ -0,0 +1,22 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, help2man, curl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libykclient";
> +  version = "2019-03-18";
>
> ```suggestion
>   version = "unstable-2019-03-18";
> ```
>
> > @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
> +, asciidoc, libxslt, docbook_xsl
> +, pam, yubikey-personalization, libyubikey, libykclient }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "yubico-pam";
> +  version = "2019-03-19";
>
> ```suggestion
>   version = "unstable-2019-03-19";
> ```
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/58603#pullrequestreview-220844669Non-text part: text/html
