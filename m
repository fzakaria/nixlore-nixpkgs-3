From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sigil: use qt5's mkDerivation
Date: Sat, 10 Aug 2019 23:45:11 +0000
Message-ID: <66435.c520188086@nixpkgs.nixlore.dev>
In-Reply-To: <66435@nixpkgs.nixlore.dev>
References: <66435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66435#issuecomment-520188086
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you apply this patch @lightbulbjim? This expression is kinda atypical.

It works as long as I retain `python3Packages.lxml` in `buildInputs`.

Would it be more idiomatic to use `mkDerivationWith buildPythonApplication` even though it's not a Python app?

> Can you also remove @RamKromberg from maintainers of this package? They haven't contributed since 0efd187 so I'd think it's safe to say it's unmaintained.

Done.
