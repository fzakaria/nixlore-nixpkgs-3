From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: biber isn't packaged in texlive (-new)
Date: Fri, 02 Sep 2016 14:48:53 +0000
Message-ID: <10926.c244396306@nixpkgs.nixlore.dev>
In-Reply-To: <10926@nixpkgs.nixlore.dev>
References: <10926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10926#issuecomment-244396306
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually the other way around: our biber version is too new for the biblatex version in texlive.  Either we upgrade biblatex, or we downgrade biber to version 1.9 (if I read the documentation correcly).

Given that these packages are that closely linked, shouldn't biber be packaged as part of texlive then?
