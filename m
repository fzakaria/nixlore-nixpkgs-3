From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OCaml Compiler Versions
Date: Fri, 23 Sep 2016 11:56:52 +0000
Message-ID: <18819.c249173004@nixpkgs.nixlore.dev>
In-Reply-To: <18819@nixpkgs.nixlore.dev>
References: <18819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18819#issuecomment-249173004
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could directly switch to 4.03, as the vast majority of packages working with 4.02 have also a working version for 4.03 (the [opam weather service](http://ows.irill.org/latest/today/weather.html) gives a neat overview of the state of packages against various compiler versions), and 4.04 is already about to land soon.

Also :+1: for keeping one (but no more) old version if needed for some packages -- but this may not be needed, as --- except for ppx --- the compiler keeps a rather good retro-compatibility.
