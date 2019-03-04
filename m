From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2018 -> 2018-final
Date: Mon, 04 Mar 2019 23:24:31 +0000
Message-ID: <56797.c469467358@nixpkgs.nixlore.dev>
In-Reply-To: <56797@nixpkgs.nixlore.dev>
References: <56797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56797#issuecomment-469467358
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about this for solution?

Perfect!

Should we disable Biber's tests on ARM? I have no idea how to solve
> Can't load '/nix/store/0wdrvy0yyqzjf20q2m2fw8njbk0c1367-perl5.28.1-Text-BibTeX-0.85/lib/perl5/site_perl/5.28.1/aarch64-linux-thread-multi/auto/Text/BibTeX/BibTeX.so' for module Text::BibTeX: libbtparse.so: cannot open shared object file: No such file or directory at /nix/store/sg676sz2hbjd3vhiq5zgyndbzka59iq1-perl-5.28.1/lib/perl5/5.28.1/aarch64-linux-thread-multi/DynaLoader.pm line 193.
