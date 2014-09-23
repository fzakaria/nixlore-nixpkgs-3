From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adds camlp4
Date: Tue, 23 Sep 2014 05:26:48 +0000
Message-ID: <4215.c56477635@nixpkgs.nixlore.dev>
In-Reply-To: <4215@nixpkgs.nixlore.dev>
References: <4215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4215#issuecomment-56477635
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the sha256 on the package in question. Now it just fails to build because it needs the changes from your commit. Please rebase on master and there should be progress. We probably want to merge this guy before #4216 .

By the way, did you consider putting your name down as a maintainer of some OCaml packages? This will allow Hydra to notify you when they fail/succeed to build and you'll be able to take advantage of monitor.nixos.org
