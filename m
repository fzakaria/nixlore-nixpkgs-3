From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-webkit
Date: Fri, 14 Oct 2016 09:17:42 +0000
Message-ID: <16199.c253750062@nixpkgs.nixlore.dev>
In-Reply-To: <16199@nixpkgs.nixlore.dev>
References: <16199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16199#issuecomment-253750062
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgeerds I mean `python.withPackages(ps: with ps; [ python dependencies of emacs-webkit ])` where `ps` is the Python package set.

Before, people would use `PYTHONPATH` to make Python libraries available but this is a better method.
