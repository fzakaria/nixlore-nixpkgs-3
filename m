From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradio: 3.7.11.1 -> 3.7.13.3
Date: Tue, 05 Jun 2018 06:12:38 +0000
Message-ID: <41431.rc192956591@nixpkgs.nixlore.dev>
In-Reply-To: <41431.rc192655612@nixpkgs.nixlore.dev>
References: <41431@nixpkgs.nixlore.dev> <41431.rc192655612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41431#discussion_r192956591
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio/default.nix b/pkgs/applications/misc/gnuradio/default.nix
> @@ -1,12 +1,12 @@
> [...]
> -, cmake, pkgconfig, git, boost, cppunit, fftw
> +, ninja, cmake, pkgconfig, git, boost, cppunit, fftw
>  # => python wrappers
>  # May be able to upgrade to swig3
>  , python, swig2, numpy, scipy, matplotlib
>  # => grc - the gnu radio companion
> -, cheetah, pygtk
> +, Mako, cheetah, pygtk # Note: GR is migrating to Mako. Cheetah shoul dbe removed for GR3.8

Oops. Fixed!
