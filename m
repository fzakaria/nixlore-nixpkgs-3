From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compile kernel with retpoline GCC support
Date: Mon, 12 Feb 2018 09:46:38 +0000
Message-ID: <34383.c364872981@nixpkgs.nixlore.dev>
In-Reply-To: <34383@nixpkgs.nixlore.dev>
References: <34383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34383#issuecomment-364872981
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our cross-compilation fixes got into the way, as kernel needs _two_ compilers in general, due to also running self-compiled stuff during the build.

If you need a fix immediately, use https://github.com/NixOS/nixpkgs/pull/34882 &ndash; I tested it this time :-)
