From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Tue, 22 Aug 2017 21:34:38 +0000
Message-ID: <8849.c324158353@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-324158353
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if you already read that, but I'd be surprised if wine64 on mac could run actual 64bit code, even if it builds: http://wine.1045685.n8.nabble.com/Wine-64-bit-td5788608.html#a5788642

Regarding the segfault: The [guide](https://wiki.winehq.org/MacOS/Building) mentions building with `clang++`. I don't know if that's implicit in Nix' darwin stdenv, but I don't see it in your build recipe. Did you get the 32bit build to work @knedlsepp?
