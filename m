From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install virtualenvwrapper for Python 3.5
Date: Sat, 04 Jun 2016 13:55:12 +0000
Message-ID: <15973.c223756925@nixpkgs.nixlore.dev>
In-Reply-To: <15973@nixpkgs.nixlore.dev>
References: <15973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15973#issuecomment-223756925
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why virtualenvwrapper is concerned about sphinx package??

Nix builds up a graph of dependencies. Sphinx 1.2.3 is somewhere an (indirect) dependency of `virtualenvwrapper`. Likely one or more packages need to be updated to get this working for you.
