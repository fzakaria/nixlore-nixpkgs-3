From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.numpy-mkl: refactor adding mkl support
Date: Mon, 22 Oct 2018 21:05:07 +0000
Message-ID: <48676.c431985874@nixpkgs.nixlore.dev>
In-Reply-To: <48676@nixpkgs.nixlore.dev>
References: <48676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48676#issuecomment-431985874
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhipple this is a goal of mine as well. I am happy to help in any way to help theses goals.

You may be interested that I have [a PR that will add binderhub](https://github.com/jupyter/repo2docker/pull/407) support for `nix`. This will mean that any nix repository can be turned into an interactive notebook only requiring a web browser.

Goals for me include: 
  - adding `mkl` support to necessary packages (scipy and scikit-learn)
  - cleaning up the python ecosystem in `nix`
  - add support for jupyterlab extensions lots of javascript...
  - adding ways to benchmark different package configurations (e.g. openblas vs mkl)
