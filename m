From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeef: 1.8.2 -> 1.8.3
Date: Sun, 29 Mar 2020 19:21:47 +0000
Message-ID: <83693.rc399841079@nixpkgs.nixlore.dev>
In-Reply-To: <83693.rc399810740@nixpkgs.nixlore.dev>
References: <83693@nixpkgs.nixlore.dev> <83693.rc399810740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83693#discussion_r399841079
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/default.nix b/pkgs/applications/audio/deadbeef/default.nix
> @@ -108,7 +108,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "Ultimate Music Player for GNU/Linux";
> -    homepage = http://deadbeef.sourceforge.net/;
> +    homepage = "http://deadbeef.sourceforge.net/";

Interesting. I'm sure I've been told to remove the quotes before.
