From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab 1.0.4 fails to build, citing missing `tornado` version which exists
Date: Wed, 31 Jul 2019 15:19:43 +0000
Message-ID: <65625.c516895676@nixpkgs.nixlore.dev>
In-Reply-To: <65625@nixpkgs.nixlore.dev>
References: <65625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65625#issuecomment-516895676
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JonathanReeve Your expression for jupyterlab is incomplete. `jupyterlab` expression in nixpkgs depends on `tornado` via `notebook`. You might want to include more stuff from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/jupyterlab/default.nix .
