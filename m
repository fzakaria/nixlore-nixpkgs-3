From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages : update some packages
Date: Fri, 19 Aug 2016 10:55:33 +0000
Message-ID: <17147.c240988905@nixpkgs.nixlore.dev>
In-Reply-To: <17147@nixpkgs.nixlore.dev>
References: <17147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17147#issuecomment-240988905
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis error looks related:

> while evaluating the file ‘/home/travis/.nox/nixpkgs/pkgs/development/compilers/ocaml/4.01.0.nix’:
> anonymous function at /home/travis/.nox/nixpkgs/pkgs/development/compilers/ocaml/generic.nix:1:1 called without required argument ‘minor_version’, at /home/travis/.nox/nixpkgs/pkgs/development/compilers/ocaml/4.01.0.nix:1:1
