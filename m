From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collission between postgresql and python*Packages.psycopg2
Date: Thu, 02 Feb 2017 10:22:14 +0000
Message-ID: <22311.c276919688@nixpkgs.nixlore.dev>
In-Reply-To: <22311@nixpkgs.nixlore.dev>
References: <22311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22311#issuecomment-276919688
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh but when the error happens, isnt is possible/sensible to backtrac the dependencies?

this would also help finding various recent other collision where the same package is in the path twice preventing kde5 and gnome3 at the same time for example
